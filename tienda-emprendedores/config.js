// Configuración de la tienda universal para emprendedores.
//
// Contactos públicos de Cristian (dueño de la plataforma) para las
// solicitudes de alta o baja de una tienda: el botón «Darme de alta
// o de baja» de la página principal prepara el mensaje y lo envía
// por WhatsApp, Telegram o correo a estos contactos, para que
// Cristian ponga en marcha o pare la tienda desde su panel de control.
//
// Telegram de Cristian: @cristianmindrut (creado y guardado por él el
// 20/12/2026). En ownerTelegram va SIN la @; el botón de Telegram abre
// t.me/cristianmindrut con el mensaje de alta/baja ya escrito.
//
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
  ownerWhatsApp: "34685416716",              // WhatsApp público de Cristian (con prefijo 34)
  ownerEmail: "cristianmindrutmindrut@gmail.com", // correo público de Cristian
  ownerTelegram: "cristianmindrut",           // usuario de Telegram de Cristian, sin @ (@cristianmindrut)
  supabaseUrl: "",      // ej.: "https://xxxxxxxx.supabase.co"
  supabaseAnonKey: ""   // clave anon public del proyecto
};
