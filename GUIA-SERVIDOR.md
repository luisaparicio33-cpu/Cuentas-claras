# Guía: configurar las tarjetas compartidas (una sola vez, la hace el titular)

Tiempo estimado: 30–40 minutos. Hacelo desde la **PC**, y tené el celular a mano.
Costo: **$0** (plan gratuito de Supabase, sin tarjeta de crédito).

Archivos del paquete que vas a usar:
- `servidor/supabase.sql` → crea la base de datos y sus reglas de seguridad.
- `servidor/notificar.ts` → la función que envía las notificaciones.
- `config.js`, `index.html`, `sw.js` → van a tu repositorio de GitHub.

---

## Paso 1 · Crear el proyecto en Supabase
1. Entrá a **supabase.com** → *Start your project* → ingresá con tu cuenta de GitHub.
2. **New project**:
   - Name: `cuentas-claras`
   - Database password: inventá una y **guardala** (casi no se usa, pero no se puede recuperar).
   - Region: **South America (São Paulo)**, la más cercana.
3. Esperá 1–2 minutos a que termine de crearse.

## Paso 2 · Crear la base de datos
1. Menú izquierdo → **SQL Editor** → **New query**.
2. Abrí `servidor/supabase.sql` con el Bloc de notas, copiá **todo** y pegalo.
3. Tocá **Run**. Tiene que decir *Success. No rows returned*.

## Paso 3 · Ajustar el inicio de sesión
1. **Authentication → Sign In / Providers → Email**: dejalo habilitado.
   Recomendado para uso familiar: **desactivá "Confirm email"**. Así nadie tiene que confirmar por mail. Si lo dejás activado, cada persona va a recibir un mail de confirmación al crear su cuenta.
2. **Authentication → URL Configuration → Site URL**: pegá el link de tu app (ej. `https://TUUSUARIO.github.io/cuentas-claras/`).

## Paso 4 · Copiar los datos de conexión
**Project Settings → API Keys** (o *Data API*). Copiá:
- **Project URL** (ej. `https://abcdefgh.supabase.co`)
- **Publishable key** (empieza con `sb_publishable_…`). En proyectos viejos se llama *anon public key* y empieza con `eyJ…`.

> ⚠️ **Nunca** copies a la app la *secret key* ni la *service_role key*.

## Paso 5 · Generar las claves de notificación (en la app)
1. Abrí la app nueva (podés usar Chrome en la PC con tu link de GitHub, después del paso 8, o en el celular).
2. **⚙️ Ajustes → Tarjetas compartidas → Configurar servidor (titular)**.
3. Pegá **Project URL** y **Publishable key**.
4. Tocá **🔑 Generar claves de notificación**:
   - La **privada** → tocá *Copiar privada* y guardala para el paso 6.
   - La **pública** queda cargada sola.
5. Tocá **Probar conexión**. Tiene que decir ✅ *Conexión correcta*. Después, **Guardar**.

## Paso 6 · Publicar la función de notificaciones
1. En Supabase: **Edge Functions → Deploy a new function → Via Editor**.
2. Nombre: **`notificar`** (exactamente así, en minúscula).
3. Borrá el código de ejemplo, pegá todo el contenido de `servidor/notificar.ts` y tocá **Deploy**.
4. Entrá a la función → **Details / Settings** → **desactivá "Verify JWT" / "Enforce JWT verification"** y guardá. La función verifica al usuario por su cuenta.
5. **Edge Functions → Secrets → Add new secret**:
   - `VAPID_PRIVATE_JWK` → pegá la clave **privada** del paso 5 (el texto completo, con las llaves `{ }`).
   - `VAPID_SUBJECT` → `mailto:tu-email@gmail.com`

## Paso 7 · Preparar config.js
En la app: **Configurar servidor → 📄 Copiar config.js**. Pegá ese texto reemplazando todo el contenido del archivo `config.js` del paquete.

## Paso 8 · Subir a GitHub
Subí a tu repositorio: **`index.html`, `sw.js` y `config.js`** (este último con tus datos). *Commit changes*, y esperá 1–3 minutos.
No subas la carpeta `servidor` (no hace falta). Si la subís, no pasa nada: no tiene datos secretos.

> `config.js` solo tiene la URL, la *publishable key* y la clave **pública**, que están hechas para ir en la app. La seguridad la dan las reglas del paso 2: cada uno ve solo lo suyo.

## Paso 9 · Tu cuenta y la invitación
1. En el celular, abrí la app (debe decir **v2.0** al pie de Ajustes).
2. **Ajustes → Tarjetas compartidas → Crear cuenta** (nombre, email, clave).
3. **Ajustes → Vías de pago → Visa Galicia** → en *Adicionales* agregá **Liliana** (si no estaba) → **Guardar** → volvé a abrir la tarjeta → al lado de Liliana tocá **🔗 Vincular**.
4. Tocá **WhatsApp** y mandale el mensaje.

## Paso 10 · Lo que hace Liliana
1. Abre el link del mensaje **en Chrome** → instala la app (⋮ → *Instalar app*).
2. Le aparece *"Te invitaron a compartir una tarjeta"* → **Crear cuenta** → se vincula sola.
3. Desde ese momento, cuando carga un gasto elige **"Visa Galicia (adicional)"** en *Vía de pago*.

## Paso 11 · Activar tus notificaciones
En tu celular: **Ajustes → Tarjetas compartidas → Notificaciones → Activar** (aceptá el permiso) → **Probar**. Te tiene que llegar *"¡Las notificaciones funcionan en este teléfono!"*.

---

## Problemas frecuentes
| Síntoma | Qué revisar |
|---|---|
| "No conecta" al probar la conexión | URL sin espacios ni `/` al final; usar la *publishable key*; haber ejecutado el SQL (paso 2). |
| "Código inválido, vencido o ya usado" | El código dura 7 días y sirve una sola vez. Generá uno nuevo desde la tarjeta. |
| "Revisá tu email" al crear la cuenta | Está activado *Confirm email* (paso 3). Confirmá el mail o desactivalo. |
| *Probar* dice "No se pudo enviar" | Que la función se llame `notificar`; *Verify JWT* desactivado; los dos secretos cargados. |
| El gasto llega pero no la notificación | Tocá *Activar* en **el teléfono del titular**. En Android: Ajustes → Apps → Chrome → Notificaciones, habilitadas. El modo ahorro de batería extremo puede demorarlas. |
| El proyecto aparece "Paused" | En el plan gratis, Supabase pausa el proyecto tras **1 semana sin uso**. Entrá al panel → *Resume project*. Con uso diario no pasa. |

## Privacidad
- A la nube va **solo** lo que el adicional carga con la tarjeta compartida: fecha, importe, cuotas, concepto y descripción.
- Todo lo demás de cada uno (otras tarjetas, cuentas, ingresos, agenda) sigue **solo en su teléfono**.
- El titular **ve** los gastos del adicional, pero no los puede modificar. El adicional **no ve** nada del titular.
