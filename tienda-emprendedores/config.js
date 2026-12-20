// Configuración de Supabase (base de datos gratuita).
// Mientras estos dos huecos estén vacíos, la página funciona en
// "modo local de demostración": los datos se guardan solo en cada
// teléfono/navegador (localStorage) y no viajan entre teléfonos.
//
// Para activar el modo multiusuario real, Cristian debe crear su
// cuenta gratuita en https://supabase.com, crear un proyecto, pegar
// aquí su URL y su clave "anon public" (Settings > API) y ejecutar
// el archivo supabase.sql en el editor SQL de Supabase.
// Pasos completos en README.md. Nunca pegues aquí la clave
// "service_role": esa es secreta y no debe salir de Supabase.
window.TIENDA_CONFIG = {
  supabaseUrl: "",      // ej.: "https://xxxxxxxx.supabase.co"
  supabaseAnonKey: "",  // clave anon public del proyecto
  ownerEmail: ""        // correo de Cristian, dueño de la plataforma (panel de control)
};
