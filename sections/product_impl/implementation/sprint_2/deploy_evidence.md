En el Sprint 1 se desplegaron en Render las cuatro APIs de la solución: Staff, Beneficiarios, POI y SGT. El Sprint 2 completa el despliegue con las piezas que el usuario final realmente abre, de modo que la solución deja de consultarse por sus endpoints y pasa a usarse desde un navegador y desde un teléfono.

La aplicación web no se desplegó como un sitio estático independiente. Se publica a través de su Backend for Frontend, que cumple dos funciones en un mismo servicio: entrega los archivos de la aplicación Angular y, bajo el mismo origen, traslada las llamadas a las APIs de la solución. Esta decisión evita que el navegador conserve tokens: el BFF mantiene la sesión en una cookie cifrada y añade el token correspondiente a cada llamada que reenvía, de manera que en el cliente solo viaja esa cookie.

El servicio sgt-bff-dev se creó en Render desde el Blueprint del repositorio backend-for-frontend, que declara el runtime Docker, el plan gratuito y la región Oregon. Sus variables incluyen su propia URL pública, el emisor de tokens de Staff, su identificador y secreto de cliente, y la dirección y el alcance de cada API a la que reenvía: SGT, Beneficiarios y POI. La duración máxima de la sesión se fijó en nueve horas y las cookies se emiten con el atributo de seguridad activo.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/01-bff-blueprint-variables.png" alt="Variables solicitadas por el Blueprint del Backend for Frontend de SGT." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
</div>

Sobre ese servicio se configuró un dominio propio. La aplicación se publica en app.sgt.soulware.lat, un nombre del dominio institucional del equipo que apunta por CNAME al servicio sgt-bff-dev en Render. El certificado TLS y la distribución quedan a cargo de la capa de borde que Render coloca delante del servicio, de modo que el equipo no administra certificados.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/02-dominio-personalizado.png" alt="Configuración del dominio app.sgt.soulware.lat sobre el servicio del BFF en Render." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
</div>

El efecto de esta configuración se comprueba en el propio navegador: la aplicación, su sesión y todas sus llamadas a datos comparten el origen app.sgt.soulware.lat. Las peticiones a POI y a Beneficiarios se resuelven bajo las rutas de la aplicación y no contra las URLs de cada API, que no quedan expuestas al cliente.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/03-origen-unico-red.png" alt="Peticiones de la aplicación resueltas bajo un mismo origen a través del BFF." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
</div>

El despliegue de SGT se actualizó para incorporar las dos capacidades nuevas del sprint, que dependen de servicios externos y por eso se configuran en el entorno y no en el código. La lectura automática de las fichas se realiza contra un modelo de visión expuesto mediante una API compatible con la de OpenAI, para la que el Blueprint declara la dirección del proveedor, el nombre del modelo y su credencial. El anclaje de las huellas digitales de los documentos se realiza contra un nodo de la cadena de bloques, del que se declaran la URL de su interfaz JSON-RPC y la clave de la cuenta desde la que SGT firma las transacciones y asume su costo. Ninguno de los dos secretos queda en el repositorio: ambos se solicitan al crear el servicio.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/04-sgt-variables-ia-blockchain.png" alt="Variables del servicio SGT para el modelo de visión y el anclaje en la cadena de bloques." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
</div>

POI recibió su propio Backend for Frontend, con el mismo diseño que el de SGT, y su aplicación web para el personal de planeamiento. El servicio poi-bff-dev se declara en el repositorio poi-bff e inicia la sesión de la persona contra Staff antes de llamar a la API de POI en su nombre. Cuando alguien tiene más de un rol en POI, la sesión se abre con el que más permisos otorga.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/05-poi-bff-despliegue.png" alt="Despliegue del Backend for Frontend de POI y su URL pública." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
</div>

La página informativa de la solución se publica por separado, como sitio estático en GitHub Pages, bajo el nombre sgt.soulware.lat del mismo dominio institucional. Al no depender de ningún servicio, permanece disponible aunque el entorno de pruebas esté detenido.

La aplicación móvil no requiere un servicio propio. Se configuró para apuntar al Backend for Frontend en app.sgt.soulware.lat y resuelve su inicio de sesión contra Staff, devolviendo el control a la aplicación mediante un enlace profundo. Su identificador de aplicación se fijó como lat.soulware.sgt, siguiendo el dominio de la organización, y la compilación de entrega se ajustó para no optimizar el código, ya que la optimización provocaba el cierre de la aplicación al iniciarse.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/deployment/06-servicios-render.png" alt="Servicios del proyecto SGT desplegados en Render al cierre del Sprint 2." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
</div>

El entorno desplegado mantiene dos limitaciones que conviene dejar registradas. La primera es que no se desplegó un almacén de objetos: las variables que apuntan al almacenamiento de los documentos escaneados se declaran con valores de relleno, de modo que esa parte del flujo se ejerce en el entorno local del equipo y no en el entorno de pruebas. La segunda es que los servicios corren en el plan gratuito de Render, que detiene las instancias sin tráfico y reinicia las bases de datos gratuitas a los treinta días; en consecuencia, la primera llamada después de un periodo de inactividad demora mientras el servicio vuelve a levantarse, comportamiento que debe considerarse al preparar una demostración.
