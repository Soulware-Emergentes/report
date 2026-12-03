Durante el Sprint 2 la aplicación web dejó de ser un conjunto de pantallas aisladas y pasó a sostener el trabajo completo de los dos roles sobre el entorno desplegado en app.sgt.soulware.lat. El agente de campo ya no crea terrenos sueltos: parte de las visitas que POI le tiene planificadas y entrega contra ellas la ficha firmada. La asistente de gerencia general recibe esa ficha con sus campos ya leídos del documento y resuelve si la aprueba. Las vistas conservan la navegación lateral, los colores y la tipografía definidos en la guía de estilos del Capítulo VI.

El espacio de trabajo organiza el sistema en tres accesos: Mapa, Visitas de seguimiento y Fichas. La barra lateral puede contraerse para ampliar el área útil y, en pantallas pequeñas, se comporta como un cajón que se abre desde la cabecera. En su extremo inferior se ubica el panel de cuenta, que muestra el nombre y el rol de la persona conectada y permite cambiar el idioma entre español e inglés y cerrar la sesión.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/01-fichas-listado.png" alt="Figura 1. Espacio de trabajo del agente de campo con la navegación lateral y el panel de cuenta." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 1. Espacio de trabajo del agente de campo con la navegación lateral y el panel de cuenta.</p>
</div>

El mapa muestra los terrenos registrados agrupados en conglomerados sobre el territorio nacional, de modo que la cantidad de parcelas de cada zona se lee antes de acercarse. Al acercar el nivel de detalle los conglomerados se separan y cada terreno aparece con su contorno. Sobre el mapa se ubican el selector de tipo de documento y el campo de búsqueda por documento del beneficiario, que lleva la vista directamente a la parcela de esa persona, además de los controles de capa base y de acercamiento.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/02-mapa-conglomerados.png" alt="Figura 2. Mapa de terrenos con conglomerados y búsqueda por documento del beneficiario." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 2. Mapa de terrenos con conglomerados y búsqueda por documento del beneficiario.</p>
</div>

Al seleccionar un terreno el sistema muestra su detalle y nombra a su titular consultando el padrón de beneficiarios, de manera que la parcela deja de ser una geometría anónima y queda asociada a la persona que la trabaja.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/03-detalle-terreno.png" alt="Figura 3. Detalle de un terreno con su titular tomado del padrón de beneficiarios." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 3. Detalle de un terreno con su titular tomado del padrón de beneficiarios.</p>
</div>

La sección Visitas de seguimiento presenta al agente las visitas que POI le tiene planificadas. Cada fila identifica al beneficiario con su documento, la descripción de la visita, el código de la tarea, su estado y la fecha de ejecución, y ofrece la acción de subir la ficha que esa visita produce. El listado se filtra por documento del beneficiario, por código de tarea y por estado entre Pendiente, Entregada y Completada, y se recorre con paginación y selección de filas por página. De este modo la ficha ya no nace de un formulario en blanco sino de una tarea planificada, y queda vinculada a ella desde el origen.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/04-visitas-seguimiento.png" alt="Figura 4. Visitas de seguimiento planificadas en POI para el agente de campo." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 4. Visitas de seguimiento planificadas en POI para el agente de campo.</p>
</div>

El formulario de carga parte de la elección de una visita pendiente. Al seleccionarla, la pantalla muestra a su beneficiario, el motivo de la visita y los datos de la parcela asociada, con su ubigeo, su área en hectáreas y su fecha de registro. La ficha firmada se adjunta en PDF arrastrándola a la zona de carga o eligiéndola desde el equipo, y se previsualiza al costado antes de confirmar el envío.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/05-subir-ficha.png" alt="Figura 5. Carga de la ficha firmada contra una visita pendiente, con los datos de la parcela y la vista previa del PDF." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 5. Carga de la ficha firmada contra una visita pendiente, con los datos de la parcela y la vista previa del PDF.</p>
</div>

La bandeja de fichas reúne las que el agente ha entregado y permite seguir su avance. Se filtra por código de ficha, por código de tarea, por estado y por el rango de fechas de subida. Los estados disponibles son Esperando a POI, En revisión, Aprobada, Rechazada y Anulada, de modo que el agente distingue lo que todavía depende de él de lo que está en manos de gerencia. Cuando ningún registro coincide con los filtros, la pantalla lo informa y ofrece limpiarlos en lugar de dejar la tabla vacía sin explicación. Cada agente ve únicamente las fichas que él mismo entregó, con el mismo criterio con que POI le muestra solo sus tareas.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/06-fichas-filtros.png" alt="Figura 6. Bandeja de fichas del agente con sus filtros y estados de seguimiento." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 6. Bandeja de fichas del agente con sus filtros y estados de seguimiento.</p>
</div>

Del lado de la asistente de gerencia general, la revisión de una ficha reúne en una sola pantalla el documento entregado y los campos que el sistema leyó de él con un modelo de visión. La revisión se ajusta al alto de la pantalla y mantiene las acciones y la nota de estado en la cabecera, de modo que la comparación entre el dato y su documento de origen no obliga a desplazarse. La asistente corrige sobre el documento los campos que lo requieran y, cuando la evaluación queda confirmada, esta se presenta como indicadores y como una tabla de insumos. Si el resultado fue un rechazo, la pantalla lo declara explícitamente en lugar de dejar la evaluación como pendiente.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/07-revision-ficha.png" alt="Figura 7. Revisión de una ficha: lectura automática de los campos frente al documento entregado." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 7. Revisión de una ficha: lectura automática de los campos frente al documento entregado.</p>
</div>

Antes de habilitar la aprobación, el sistema comprueba que el documento conserve la huella digital que se le calculó al momento de la entrega y que quedó anclada en la cadena de bloques. La pantalla informa si el documento está íntegro o si fue alterado después de su envío, y en ese segundo caso la aprobación queda bloqueada. La aprobación se confirma en un diálogo, de modo que no se resuelve por un clic involuntario.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/execution/08-integridad-aprobacion.png" alt="Figura 8. Comprobación de integridad del documento y confirmación de la aprobación." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Figura 8. Comprobación de integridad del documento y confirmación de la aprobación.</p>
</div>

La asistente dispone además del listado completo de visitas de seguimiento registradas en POI, y no solo de las de un agente, lo que le permite ubicar la visita que originó cada ficha y seguir el avance del plan sin salir del sistema.
