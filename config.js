// =====================================================================
//  Antiva v6.4 · Servidor único (tarjetas compartidas)
//  Completo con el servidor que ya usabas (tomado de tu respaldo).
//  Con estos datos, la app usa SIEMPRE este servidor: ningún link ni respaldo lo cambia.
//  Solo tiene la URL, la clave publicable y la clave PÚBLICA de notificaciones:
//  están hechas para ir en la app. Nunca pongas acá la secret / service_role key.
// =====================================================================
window.CC_CONFIG = {
  supabaseUrl: "https://gdfmahriakbxbdtidkbi.supabase.co",   // ej: "https://abcdefgh.supabase.co"
  supabaseKey: "sb_publishable_FI66OEXUjmwIvXgMEHh1xg_tY7NIkkN",   // la "Publishable key" (o "anon public key") del proyecto
  vapidPublic: "BNwZo1qp0s28vsy8a6iso8-0Cy3yXbfzmPOG4SWNsY5pIFiz96YmlAriw3rH7WB3FLhYeEiKdEYOrl-HzY48lKQ"    // clave PÚBLICA de notificaciones (la genera la app)
};
