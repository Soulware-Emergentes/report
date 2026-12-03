Durante el Sprint 2 la aplicación web SGT incorporó las pantallas del flujo de fichas de campo y nuevas interacciones en el mapa de terrenos. Las vistas mantienen el logotipo institucional, la navegación lateral y los estilos definidos para la aplicación.

En el mapa, al hacer clic sobre un terreno se abre un panel con su detalle y el nombre de su propietario tomado del padrón de beneficiarios. El buscador del mapa ubica el terreno de un beneficiario a partir de su documento legal.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/01-detalle-terreno.png" alt="Detalle de un terreno seleccionado en el mapa." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Detalle de un terreno seleccionado en el mapa.</p>
</div>

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/02-busqueda-terreno.png" alt="Búsqueda de un terreno por el documento de su beneficiario." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Búsqueda de un terreno por el documento de su beneficiario.</p>
</div>

La vista Visitas de seguimiento lista las tareas que POI asigna al agente de campo, con el beneficiario de cada una, su estado y su fecha de ejecución. Se filtra por documento del beneficiario, código de tarea y estado. Cada visita pendiente ofrece subir su ficha, y las entregadas o completadas enlazan a la revisión de su ficha.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/03-visitas-seguimiento.png" alt="Visitas de seguimiento asignadas al agente de campo." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Visitas de seguimiento asignadas al agente de campo.</p>
</div>

La pantalla de subida reúne a la izquierda la visita seleccionada, con su beneficiario, su terreno en un mapa pequeño y los datos del terreno, junto con la zona de carga del PDF. A la derecha muestra la vista previa del archivo adjunto.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/04-subida-ficha.png" alt="Pantalla de subida de una ficha con la vista previa del PDF." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Pantalla de subida de una ficha con la vista previa del PDF.</p>
</div>

Antes de enviar, un diálogo de confirmación muestra el archivo y la tarea a la que corresponde, y pide verificar que la ficha sea legible. Al volver a la vista de origen, un aviso enlaza a la ficha enviada.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/05-confirmacion-subida.png" alt="Diálogo de confirmación de la subida." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Diálogo de confirmación de la subida.</p>
</div>

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/06-aviso-ficha-enviada.png" alt="Aviso de la ficha enviada." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Aviso de la ficha enviada.</p>
</div>

La vista Fichas de campo lista las fichas por páginas, con filtros por código, tarea, estado y fechas de envío.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/07-listado-fichas.png" alt="Listado de fichas de campo con sus filtros." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Listado de fichas de campo con sus filtros.</p>
</div>

La asistente de gerencia general abre una ficha entregada junto a su escaneo, confirma el documento del beneficiario, los insumos utilizados y las fechas de evaluación, y la aprueba o la rechaza. El resto de usuarios ve la ficha en modo lectura.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/08-revision-ficha.png" alt="Revisión de una ficha entregada frente a su escaneo." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Revisión de una ficha entregada frente a su escaneo.</p>
</div>

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/09-ficha-solo-lectura.png" alt="Ficha en modo lectura para el agente de campo." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Ficha en modo lectura para el agente de campo.</p>
</div>

La aplicación web de POI se incorporó en este sprint. Su panel muestra el avance del plan frente a sus metas: el porcentaje de entregas confirmadas, el estado de las tareas, las entregas acumuladas en el tiempo y por día, y el avance de cada actividad.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/10-poi-tablero.png" alt="Panel de avance del plan en la aplicación web de POI." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Panel de avance del plan en la aplicación web de POI.</p>
</div>

La vista Planes muestra cada plan registrado con sus objetivos y, dentro de cada uno, sus actividades con su unidad, su meta y su estado.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/11-poi-planes.png" alt="Planes registrados con sus objetivos y actividades." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Planes registrados con sus objetivos y actividades.</p>
</div>

Quien no es planificador, analista ni administrador en POI ve una pantalla que le indica que no tiene acceso, con la opción de cerrar sesión.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/12-poi-sin-acceso.png" alt="Pantalla de acceso denegado de la aplicación web de POI." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Pantalla de acceso denegado de la aplicación web de POI.</p>
</div>
