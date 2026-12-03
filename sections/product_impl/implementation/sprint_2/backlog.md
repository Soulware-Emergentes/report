El Sprint Backlog 2 descompone las historias de usuario del Sprint 2 en las tareas que el equipo realizó para implementarlas. Incluye las dos historias que quedaban en el Product Backlog, SGT-6 y SGT-5, y las tareas que llevan a las aplicaciones web y móvil las historias cuyos servicios web se implementaron en el Sprint 1.

<div style="width: 100%; margin: 0 auto; font-family: Arial, sans-serif; font-size: 12px;">
    <table style="width: 100%; border-collapse: collapse; border: 1px solid #333;">
        <thead>
            <tr>
                <th colspan="2" style="border: 1px solid #333; padding: 8px 10px; text-align: left;">User Story</th>
                <th colspan="6" style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Work-Item / Task</th>
            </tr>
            <tr>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Id</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Title</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Id</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Title</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Description</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Estimation (Hours)</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Assigned To</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Status</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Verificar la integridad del documento digitalizado al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T20</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Huella del escaneo al enviar la ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT calcula la huella SHA-256 del PDF escaneado al enviarse la ficha, leyéndolo directamente desde el almacén de objetos.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Verificar la integridad del documento digitalizado al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T21</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Anclaje de huellas en la cadena de bloques</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un proceso programado agrupa las huellas aún no ancladas, guarda la raíz de su árbol de Merkle en una transacción de Ethereum y sigue cada lote hasta que se mina o se descarta, en cuyo caso vuelve a anclar sus fichas.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Verificar la integridad del documento digitalizado al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T22</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Aprobación solo de escaneos inalterados</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Al aprobar, SGT vuelve a calcular la huella del escaneo y rechaza la aprobación si ya no coincide con la tomada al enviarse.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Verificar la integridad del documento digitalizado al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T23</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Consulta de integridad de la ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT compara la huella actual del escaneo con la del envío y, una vez minado su lote, la raíz recalculada con la que quedó en la cadena de bloques.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Verificar la integridad del documento digitalizado al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T24</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Indicador de integridad en la revisión web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La aplicación web muestra junto al PDF si el escaneo sigue íntegro y en qué estado está su anclaje, con el bloque, la fecha y el enlace a la transacción.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Revisar los campos críticos extraídos al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T25</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Lectura del escaneo con un modelo de visión</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Al enviarse la ficha, un modelo de visión compatible con la API de OpenAI lee el documento del beneficiario, las fechas y los insumos usados, con hasta tres reintentos automáticos.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Revisar los campos críticos extraídos al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T26</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Consulta y nueva solicitud de la lectura</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El detalle de la ficha muestra el estado de su lectura y lo leído, y la asistente de gerencia general puede pedirla de nuevo si falló.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Revisar los campos críticos extraídos al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T27</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Revisión de la ficha junto a su escaneo</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La asistente revisa una ficha entregada al lado de su PDF, confirma lo que dice y la aprueba o rechaza, confirmando la aprobación en un diálogo.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Revisar los campos críticos extraídos al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T28</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Llenado de la revisión con la lectura de la IA</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La revisión ofrece un resumen generado por la IA que llena los campos vacíos e indica en cada campo si sigue igual a lo leído o fue corregido.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Revisar los campos críticos extraídos al validar una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T29</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Presentación de la evaluación confirmada</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una ficha revisada muestra su evaluación confirmada en recuadros y una tabla de insumos, y una ficha rechazada indica que no tiene evaluación.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Subir la ficha diligenciada para su almacenamiento y verificación de integridad</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T30</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Envío de fichas desde las visitas de seguimiento</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El agente de campo abre el envío desde una visita de seguimiento pendiente, ve al beneficiario y su terreno, adjunta el PDF y lo sube tras confirmar que es legible.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Subir la ficha diligenciada para su almacenamiento y verificación de integridad</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T31</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Almacén local de escaneos en Garage</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El almacén de objetos local para los escaneos pasa de MinIO a Garage, sin cambiar el cliente S3 de SGT.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">2</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Buscar y filtrar las fichas registradas</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T32</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Listado de fichas en la aplicación web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La aplicación web lista las fichas por páginas y las filtra por código, tarea, estado y fechas de envío.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-7</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Consultar los datos del beneficiario durante la validación de una ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T33</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Beneficiario y visita en la revisión de la ficha</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La revisión muestra la visita de seguimiento que entrega la ficha y el nombre del beneficiario tomado del padrón, al que la asistente ahora tiene acceso.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Buscar y filtrar las tareas registradas</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T34</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Tareas con responsable y visitas de seguimiento en POI</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">POI identifica al beneficiario de cada visita por su documento legal y a la persona responsable de cada tarea; un miembro ve solo las suyas y un analista, todas.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Buscar y filtrar las tareas registradas</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T35</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Listado de visitas de seguimiento en la aplicación web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El agente de campo ve las visitas que POI le asignó y la asistente ve todas, filtrables por actividad.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Buscar y filtrar las tareas registradas</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T36</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Acceso a POI desde el BFF</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El BFF obtiene en silencio un token de POI como miembro o analista según el rol de la persona, y Staff registra los permisos y el cliente que lo hacen posible.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Consultar el avance del PEI y del POI según las tareas registradas</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T37</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Registro del plan completo en POI</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">POI registra un plan con sus objetivos y actividades en una sola petición, admite tareas genéricas sin beneficiario y carga un conjunto de datos del plan 2026-2030.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-2</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Enviar coordenadas de georreferenciación de terreno mediante archivo</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T38</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Detalle y búsqueda de terrenos en el mapa web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El mapa muestra el detalle de un terreno al hacer clic, con el nombre de su propietario, y lo encuentra por el documento legal del beneficiario.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-2</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Enviar coordenadas de georreferenciación de terreno mediante archivo</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T39</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Registro de terrenos en la aplicación móvil</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La aplicación móvil busca al beneficiario en el padrón, lee el archivo de la estación total y muestra el terreno en un mapa antes de registrarlo.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">10</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Vilca Saboya, Diego Alejandro</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-2</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Enviar coordenadas de georreferenciación de terreno mediante archivo</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T40</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Verificación de propiedad y mapa en la aplicación móvil</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La aplicación móvil verifica que el beneficiario no tenga ya un terreno antes del registro y muestra los terrenos agrupados y con su contorno.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Crispin Ramos, Daniel Franco</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-10</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Iniciar sesión con credenciales institucionales</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T41</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Inicio de sesión en la aplicación móvil</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La aplicación móvil inicia sesión con Staff, primero a través del BFF con un enlace profundo y luego directamente, guardando la sesión cifrada.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Vilca Saboya, Diego Alejandro</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-10</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Iniciar sesión con credenciales institucionales</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T42</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Inicio de sesión directo con Staff en la aplicación móvil</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La aplicación móvil inicia sesión directamente con Staff y usa un token propio para cada API.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Crispin Ramos, Daniel Franco</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-11</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Cerrar sesión</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T43</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Cierre de sesión en la aplicación móvil</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La aplicación móvil cierra la sesión en Staff y borra la sesión guardada en el dispositivo.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">2</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Crispin Ramos, Daniel Franco</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-11</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Cerrar sesión</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">T44</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Panel de cuenta en la aplicación web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El pie del menú lateral muestra a la persona y su rol, permite cambiar entre inglés y español y cerrar sesión, y en pantallas pequeñas el menú se abre como cajón.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Orozco Torres, Álvaro Joaquín</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Done</td>
            </tr>
        </tbody>
    </table>
</div>
