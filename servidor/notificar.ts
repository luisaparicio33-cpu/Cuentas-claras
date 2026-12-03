// =====================================================================
//  Antiva · Función "notificar" (Supabase Edge Function)
//  Envía una notificación push al titular cuando el adicional carga,
//  modifica o borra un gasto con la tarjeta compartida.
//  Secretos necesarios (Edge Functions → Secrets):
//    VAPID_PRIVATE_JWK  → la clave privada que genera la app (texto JSON)
//    VAPID_SUBJECT      → mailto:tu-email@ejemplo.com
//  SUPABASE_URL y SUPABASE_SERVICE_ROLE_KEY los provee Supabase solo.
// =====================================================================
import { createClient } from "npm:@supabase/supabase-js@2";
import { buildPushHTTPRequest } from "npm:@pushforge/builder@2";

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};
const json = (o: unknown, status = 200) =>
  new Response(JSON.stringify(o), { status, headers: { ...cors, "Content-Type": "application/json" } });

const admin = createClient(Deno.env.get("SUPABASE_URL")!, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!);

type Payload = Record<string, unknown> | ((lang: string) => Record<string, unknown>);
async function enviar(usuario: string, payload: Payload) {
  const priv = Deno.env.get("VAPID_PRIVATE_JWK");
  if (!priv) throw new Error("Falta el secreto VAPID_PRIVATE_JWK");
  let jwk: JsonWebKey;
  try { jwk = JSON.parse(priv); } catch {
    throw new Error("El secreto VAPID_PRIVATE_JWK no es la clave privada (debe empezar con {\"kty\"). Generá las claves en la app y volvé a cargarlo.");
  }
  const { data: subs, error } = await admin.from("push_subs").select("*").eq("usuario", usuario);
  if (error) throw error;
  const resultados: (number | string)[] = [];
  for (const s of subs ?? []) {
    try {
      const { endpoint, headers, body } = await buildPushHTTPRequest({
        privateJWK: jwk,
        subscription: { endpoint: s.endpoint, keys: { p256dh: s.p256dh, auth: s.auth } },
        message: {
          payload: typeof payload === "function" ? payload(s.lang || "es") : payload,
          adminContact: Deno.env.get("VAPID_SUBJECT") ?? "mailto:admin@example.com",
          options: { ttl: 86400, urgency: "high" },
        },
      });
      const r = await fetch(endpoint, { method: "POST", headers, body });
      if (r.status === 404 || r.status === 410) {
        await admin.from("push_subs").delete().eq("endpoint", s.endpoint); // teléfono dado de baja
      }
      resultados.push(r.status);
    } catch (e) {
      resultados.push(String(e));
    }
  }
  return resultados;
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  try {
    const token = (req.headers.get("Authorization") ?? "").replace(/^Bearer\s+/i, "");
    const { data: { user }, error: authErr } = await admin.auth.getUser(token);
    if (authErr || !user) return json({ error: "No autenticado" }, 401);
    const b = await req.json();

    // Prueba desde la app: notifica al propio usuario
    if (b.test) {
      const enviados = await enviar(user.id, (lang) => ({
        title: "🔔 Antiva",
        body: lang === "en" ? "Notifications work on this phone!" : "¡Las notificaciones funcionan en este teléfono!",
        tag: "prueba", url: "./",
      }));
      return json({ ok: true, enviados });
    }

    const { data: v } = await admin.from("vinculos").select("*").eq("id", b.vinculo).single();
    if (!v || v.adicional !== user.id) return json({ error: "Sin permiso sobre este vínculo" }, 403);
    const { data: g } = await admin.from("gastos_compartidos").select("*")
      .eq("vinculo", b.vinculo).eq("id", b.id).single();
    if (!g) return json({ error: "Gasto no encontrado" }, 404);

    // Tope mensual (opcional): cuánto lleva usado el adicional este mes
    let usado = 0;
    const tope = Number(v.tope || 0);
    if (tope > 0) {
      const ym = new Date().toISOString().slice(0, 7);
      const { data: gm } = await admin.from("gastos_compartidos").select("importe,moneda,fecha")
        .eq("vinculo", b.vinculo).eq("borrado", false).gte("fecha", ym + "-01");
      usado = (gm ?? []).filter((x) => String(x.fecha).slice(0, 7) === ym && (x.moneda || "ARS") === (g.moneda || "ARS"))
        .reduce((a, x) => a + Number(x.importe), 0);
    }
    const enviados = await enviar(v.titular, (lang) => {
      const en = lang === "en";
      const imp = new Intl.NumberFormat(en ? "en-US" : "es-AR", { style: "currency", currency: g.moneda || "ARS" }).format(g.importe);
      const verbo = en
        ? (b.accion === "baja" ? "deleted" : b.accion === "cambio" ? "edited" : "added")
        : (b.accion === "baja" ? "borró" : b.accion === "cambio" ? "modificó" : "cargó");
      const cuotas = g.cuotas > 1 ? (en ? `${g.cuotas} installments` : `${g.cuotas} cuotas`) : "";
      return {
        title: en ? `💳 ${v.adicional_nombre} ${verbo} an expense` : `💳 ${v.adicional_nombre} ${verbo} un gasto`,
        body: [imp, g.descripcion || g.cat_nombre || "", v.tarjeta, cuotas].filter(Boolean).join(" · ") + (tope > 0 ? (() => {
          const f = (n: number) => new Intl.NumberFormat(en ? "en-US" : "es-AR", { style: "currency", currency: g.moneda || "ARS", maximumFractionDigits: 0 }).format(n);
          const pc = Math.round(usado / tope * 100);
          return en ? `\n${pc >= 100 ? "⚠️ Over the limit: " : ""}${f(usado)} of ${f(tope)} this month (${pc}%)`
                    : `\n${pc >= 100 ? "⚠️ Superó el tope: " : ""}lleva ${f(usado)} de ${f(tope)} este mes (${pc}%)`;
        })() : ""),
        tag: `gasto-${g.id}`,
        url: "./",
      };
    });
    return json({ ok: true, enviados });
  } catch (e) {
    return json({ error: String(e) }, 500);
  }
});
