# Tienda universal para emprendedores — versión GitHub sin IA

Página pública e instalable para regalar a pequeños emprendedores.
Todo gratis para el usuario: **sin botones de IA** (plantillas inteligentes
que rellenan textos con los datos que escriba cada uno), carrito con
**campo de pago sin tarjeta** (transferencia, efectivo a la recogida o
contra reembolso, Bizum de comercio opcional con su aviso, o pago acordado),
panel propio para cada emprendedor (productos con foto, nombre y logotipo
con iniciales y colores o imagen subida, «Sobre nosotros» y descripciones
por plantilla, contactos, pagos, CRM sencillo, pedidos y ventas) y panel
de control del dueño **sin porcentajes**: la tienda es gratuita y la recompensa, si el emprendedor quiere, es voluntaria en productos (miel, aceite, queso, almendras…), de cada
tienda, los pedidos sin marcar cobrados y el botón de activar/desactivar
cada página.

En la página principal hay un botón visible **«Darme de alta o de baja»**:
abre un formulario sencillo (nombre, nombre de la tienda, alta o baja,
teléfono/correo de contacto y mensaje opcional) y prepara el mensaje ya
escrito para enviarlo a Cristian por **WhatsApp**, **Telegram**
(@cristianmindrut, creado por él el 20/12/2026 y configurado en
`ownerTelegram` de `config.js`, sin @) o **correo** (contactos públicos en
`config.js`), para que él ponga en marcha o pare la tienda desde su panel
de control a petición del cliente.

## Estado actual: modo local de demostración

Tal como está publicada, la página funciona en **modo local**: cada tienda,
producto, pedido y venta se guarda **solo en el teléfono o navegador donde
se crea** (localStorage). Sirve para verla, probarla y enseñarla, pero
**no es todavía multiusuario real**: un emprendedor que se registre en su
teléfono no aparecerá en el panel de control de Cristian en otro teléfono.

## Para activar el multiusuario real (Supabase Free)

Hace falta que Cristian cree su cuenta gratuita y pegue sus claves.
Nadie puede crear esa cuenta por él. Pasos, guiados uno a uno cuando él diga:

1. Entrar en https://supabase.com y crear la cuenta gratuita (con su correo).
2. Crear un proyecto nuevo (plan Free) y guardar la contraseña de la base de datos.
3. En **SQL Editor**, pegar y ejecutar entero el archivo `supabase.sql`
   (antes, cambiar `PON_AQUI_EL_CORREO_DE_CRISTIAN` por su correo).
4. En **Storage**, crear un bucket público llamado `productos` para las fotos.
5. En **Settings > API**, copiar la **Project URL** y la clave **anon public**
   (nunca la `service_role`, que es secreta).
6. Pegar esos dos valores y su correo en `config.js` y volver a publicar.
7. Conectar la página a Supabase (registro con correo y contraseña de
   Supabase Auth, tiendas/productos/pedidos en las tablas y panel del dueño
   con la función `panel_dueno()`, que solo devuelve tiendas y pedidos sin cobrar).

Avisos honestos del plan gratuito: el proyecto se pausa tras una semana sin
actividad (se reactiva desde su panel; con tiendas activas a diario no
debería pausarse) y las fotos ocupan el 1 GB gratuito de Storage.

## Archivos

- `index.html` — la aplicación completa (escaparate, carrito y pago,
  registro, panel propio, panel de control).
- `config.js` — contactos públicos de Cristian para alta/baja (WhatsApp,
  Telegram @cristianmindrut y correo) y huecos para la URL y la clave anon
  de Supabase.
- `supabase.sql` — tablas y políticas de seguridad (cada tienda aislada;
  el dueño solo ve las tiendas y los pedidos sin cobrar).
- `manifest.json`, `sw.js`, `icon.svg` — instalación en el teléfono con
  icono propio y funcionamiento sin conexión tras la primera visita.

## Reglas de la plataforma

- El pago va directo del cliente al emprendedor; la plataforma registra el
  pedido con su código antes de mostrar cómo pagar (el IBAN nunca sale en
  el escaparate). Sin porcentajes desde v9.
- El Bizum personal no es para cobrar ventas de un negocio; el de comercio
  lo contrata cada emprendedor con su banco y la comisión la pone su banco.
- Sin ventas reales ni alta antes de la cita del SEPE del 7/01/2027. Desde v9 (20/12/2026) no hay 2 %: recompensa voluntaria en productos
  es un ingreso y hay que preguntar cómo afecta a la prestación/subsidio
  y a un futuro IMV.

## Diseño móvil (v4, 20/12/2026)

Tras la captura de Cristian en la que la tabla del panel de control se salía
del recuadro por la derecha en su teléfono, el panel de control ya no usa
tabla: cada emprendedor es una tarjeta apilada dentro de la tarjeta principal
(nombre, correo, pedidos sin cobrar, estado y botón
activar/desactivar bien visible), con un resumen en tres cajitas. En pantallas
estrechas (360–400 px) el resto de tablas (carrito, productos, pedidos,
empresas) también se apilan como tarjetas, sin scroll horizontal.

## Selector de foto: galería o Descargas (v5, 20/12/2026)

Donde se sube una foto (producto y logotipo) hay dos botones claros:
**«Elegir de la galería»** (abre la galería de fotos, solo imágenes) y
**«Elegir de Descargas / archivos»** (abre el selector de archivos de
Android, donde se puede buscar en Descargas; después la página comprueba
que el archivo elegido sea una imagen JPG, PNG, WebP o GIF y avisa si no
lo es). El selector exacto que se abre lo decide el teléfono/navegador:
en Chrome de Android, el botón de galería suele abrir las fotos y el de
Descargas/archivos el explorador de archivos. Sin cámara forzada.

## Crear logotipo con Nano Banana gratuito (v6, 20/12/2026)

En **Mi panel → Nombre y logotipo**, junto a las iniciales con colores y a
subir una imagen, hay la opción **«O crear logotipo con Nano Banana
(gratis)»**: campos cortos (símbolo o idea, estilo y colores), botón que
prepara el texto listo para pegar en Nano Banana gratuito (app Gemini),
botón **«Copiar el texto»** e instrucciones paso a paso (abrir Gemini,
pegar el texto, guardar la imagen generada, volver a la página y subirla
con «Elegir de la galería» o «Elegir de Descargas / archivos»). Aviso de
revisar que el nombre de la tienda se lea bien en el logotipo generado.
Sin IA dentro de la página ni claves de pago: solo el texto listo para la
herramienta gratuita externa, como la mejora de foto de producto.

## Botón activo de la navegación superior (v7, 20/12/2026)

Los botones de arriba (Escaparate, Carrito, Mi panel, Control y Mi cuenta /
Crear mi tienda gratis) marcan la vista actual: el botón activo se queda con
fondo verde oscuro, texto blanco en negrita y borde claro
(`aria-current="page"`), y el marcado se actualiza al cambiar de vista,
también cuando se llega por otros caminos (añadir al carrito, registrarse,
entrar en Mi panel o en Control, cerrar sesión).

## Tamaños del logotipo (v8, 20/12/2026)

En **Mi panel → Nombre y logotipo** hay un menú **«Tamaño del logotipo»**
con cinco opciones: **Pequeño, Mediano, Grande, Muy grande y Exagerado**.
Al elegir se ve una **vista previa en vivo** (con las iniciales y el color,
o con la imagen subida/elegida y el nombre de la tienda), se guarda con el
botón «Guardar nombre y aspecto» y se aplica en el escaparate tanto al
logotipo de iniciales como a la imagen subida. «Exagerado» es visiblemente
el más grande y en pantallas estrechas se adapta al ancho disponible sin
salirse del recuadro (el rótulo se reparte y el logotipo nunca supera el
ancho de su tarjeta). Sin IA.


## Sin 2 %: recompensa voluntaria en productos (v9, 20/12/2026)

Cristian decidió no cobrar ningún 2 % («esto trae mucho lío»). La tienda es gratuita, sin porcentajes. Si un emprendedor quiere agradecerlo, puede recompensar a Cristian con productos de su tierra —miel, aceite, queso, almendras…—, de forma voluntaria y sin obligación. El panel de Control ya no calcula ningún porcentaje.


## Beneficios solo a título informativo (v10, 20/12/2026)

En el panel de Control, Cristian ve los beneficios registrados de cada emprendedor (este mes y en total) solo a título informativo, para ver cómo les va. Sin porcentajes y sin cobrar nada por ello; la recompensa sigue siendo voluntaria en productos.


## Pack de marketing sencillo (v11, 20/12/2026)

Botón «Compartir esta tienda» por WhatsApp/Telegram y copiar enlace, «Oferta de la semana» visible en el escaparate, «Clientes contentos» (una frase por línea), pueblo y horario junto al nombre, y «Avísame cuando haya» en productos agotados. Todo se rellena en Mi panel → Marketing sencillo.
