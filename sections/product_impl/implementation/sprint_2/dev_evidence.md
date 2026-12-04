Durante el Sprint 2 el equipo avanzó en ocho repositorios de la organización Soulware-Emergentes: la aplicación web, su BFF (backend-for-frontend), los servicios web SGT, POI y Staff, la nueva aplicación móvil, y la nueva aplicación web de POI con su BFF. Como en el Sprint 1, el trabajo de cada producto se hizo en ramas feature y se integró en develop mediante pull requests.

En POI cada tarea nombra ahora a la persona de Staff responsable de realizarla, y el seguimiento de beneficiarios identifica al beneficiario por su documento legal en lugar de un identificador del padrón; ambos cambios se aplican con la migración V6. POI reconoce además el rol member, que tiene quien puede recibir tareas. Las tareas de todo tipo se siguen listando en /api/v1/tasks con los datos comunes a todas, mientras que los seguimientos de beneficiarios tienen su propio recurso, /api/v1/beneficiary-follow-ups, para definirlos, listarlos y consultarlos con su beneficiario. Los planificadores y analistas ven todas las tareas y pueden filtrarlas por responsable; un miembro ve solo las suyas, y una tarea ajena se le responde como no encontrada.

Staff otorga el rol member de POI a cada persona del entorno dev mediante un grupo Everyone al que todas pertenecen, y permite que el BFF de SGT pida un token de POI actuando como miembro. El hub de aplicaciones ahora muestra un cliente solo a quien tiene un rol en la API de su propia aplicación, de modo que el acceso del BFF a POI no hace aparecer la aplicación web a quien solo tiene un rol en POI. Después del inicio de sesión en SGT, el BFF obtiene ese token en silencio, igual que el del padrón de beneficiarios, y reenvía a POI las llamadas de la aplicación web bajo /api/poi. El token es opcional, así que una persona sin el rol member igual inicia sesión.

En SGT, el almacén de escaneos de fichas del entorno local pasó de MinIO, cuya edición comunitaria fue archivada, a Garage. El script scripts/scans/start-garage.sh levanta un nodo de Garage en Docker, crea el bucket field-sheets, importa la clave de desarrollo y permite que la aplicación web suba y abra escaneos desde su origen. El cliente S3 de SGT no cambió; solo cambió su configuración.

En la aplicación web, el mapa muestra el detalle de un terreno al hacer clic sobre él, con el nombre de su propietario tomado del padrón, y permite ubicar un terreno por el documento legal de su beneficiario. El agente de campo cuenta con la lista de las visitas de seguimiento que POI le asigna, con el nombre de cada beneficiario obtenido del padrón en una sola consulta, filtros por documento, código y estado, y su fecha de ejecución. Desde una visita pendiente, o desde el listado de fichas, abre la pantalla de subida, que muestra a la izquierda la visita con su beneficiario y su terreno en un mapa pequeño, y a la derecha el PDF adjunto. Un diálogo de confirmación le pide revisar que la ficha sea legible antes de subirla, y al volver un aviso enlaza a la ficha enviada. Las visitas entregadas o completadas enlazan, en cambio, a la revisión de su ficha.

Las fichas se listan por páginas con filtros por código, tarea, estado y fechas de envío. La asistente de gerencia general abre una ficha entregada junto a su PDF, confirma lo que indica y la aprueba o rechaza; el resto de usuarios la ve en modo lectura, sin evaluar o con su evaluación una vez aprobada. Además, todos los selectores dibujan su flecha con el mismo margen que su texto.

SGT lee ahora cada ficha al enviarla. Un modelo de visión, al que SGT llama con la API de chat completions de OpenAI, lee las dos primeras páginas del PDF y devuelve el documento del beneficiario, las fechas de evaluación y de aseguramiento y los insumos usados; cada campo se valida por separado y el que no se sostiene queda vacío. La lectura se reintenta hasta tres veces si el modelo no responde, y la asistente de gerencia general puede volver a pedirla cuando falla. En la aplicación web, la revisión de una ficha parte de lo que se leyó, muestra la visita de seguimiento de POI que la ficha entrega y pide confirmar la aprobación en un diálogo. Para mostrar esa visita, Staff permite que la asistente de gerencia general lea POI como analista y busque beneficiarios en el padrón, y el BFF de SGT le pide su token de POI actuando como analista; la asistente ve además todas las visitas de seguimiento, no solo las propias.

SGT toma también la huella SHA-256 de cada PDF al enviarse la ficha, y no permite aprobar una ficha cuyo PDF cambió desde entonces. Cada diez minutos, una tarea programada agrupa las huellas aún no ancladas en un lote, calcula la raíz de su árbol de Merkle y la registra en una cadena de bloques compatible con Ethereum con una sola transacción, que luego sigue hasta que se mina o se descarta. El recurso /api/v1/field-sheets/{fieldSheetId}/integrity compara la huella registrada con la que el PDF tiene en ese momento y, si su lote está confirmado, vuelve a calcular la raíz y la compara con la que guarda la cadena.

POI cuenta con su propia aplicación web, poi-web, y su propio BFF, poi-bff, en dos repositorios nuevos. El planificador descarga desde poi-web una plantilla de Excel, la llena con el plan aprobado, sus objetivos y sus actividades, y la sube; la aplicación lee el libro en el navegador y muestra el plan con los códigos que POI le asignará, o cada problema encontrado por hoja y fila, antes de enviarlo. POI registra el plan entero en una sola solicitud, POST /api/v1/plans, que solo acepta un planificador o un administrador, y deja de definir objetivos y actividades por separado. Staff registra a poi-bff como cliente confidencial en lugar del cliente público que iba a usar la aplicación de POI. La lista de planes muestra cada plan con sus objetivos, sus actividades, sus metas y lo que está completo. Una persona con varios roles en POI entra con el de mayor alcance, porque poi-bff pide su token como administrador, planificador o analista, en ese orden, y quien solo tiene el rol member ve una pantalla que le indica que no tiene acceso.

POI distingue además las tareas genéricas, que no tienen beneficiario, de los seguimientos, con la migración V7, y ambas cuentan para el avance de su actividad. poi-web incorpora un tablero que muestra, para el plan, el avance frente a sus metas, el estado de sus tareas, las entregas acumuladas y diarias en gráficos y un resumen por actividad. Su interfaz adopta el panel de cuenta, el cambio de idioma y el menú lateral como cajón en pantallas pequeñas definidos para la aplicación web de SGT.

Staff define con qué roles se abre cada aplicación desde el hub, en la tabla client_launch_roles de su migración V6. Así, POI aparece en el hub solo a planificadores, analistas y administradores, y no a quien únicamente tiene el rol member que el BFF de SGT necesita.

En la aplicación web, la revisión de una ficha indica si su PDF sigue intacto y si su huella ya está anclada en la cadena de bloques. El menú lateral reemplaza la vista de sesión por un panel de cuenta con el cambio de idioma y el cierre de sesión, y en pantallas pequeñas se convierte en un cajón; la revisión de una ficha se ajusta a la pantalla y una ficha rechazada indica que no tiene evaluación. El mapa de terrenos se ofrece solo al agente de campo, el único rol al que SGT responde los terrenos. SGT, a su vez, limita las fichas según quien consulta: la asistente de gerencia general ve todas y el agente de campo solo las que envió, de modo que una ficha ajena, su PDF o su integridad se le responden como no encontrados.

Para probar las pantallas y los tableros con datos cercanos a los reales, se preparó un conjunto de datos en español para Staff, Beneficiarios, SGT y POI: el plan 2026-2030 con sus objetivos, actividades y tareas, 120 beneficiarios con sus terrenos, 24 personas del personal y 108 fichas en todos sus estados, cada una con su propio PDF escaneado. Al cierre del sprint, develop se integró en main en cada repositorio para el despliegue de producción.

Por último, se creó el repositorio mobile-app con la configuración inicial del proyecto Android.

La siguiente tabla reúne los commits de implementación de cada repositorio, con la rama en la que se hicieron.

<div style="width: 100%; margin: 0 auto; font-family: Arial, sans-serif; font-size: 12px;">
    <table style="width: 100%; border-collapse: collapse; border: 1px solid #333;">
        <thead>
            <tr>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Repository</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Branch</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Commit Id</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Commit Message</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Commit Message Body</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Committed on (Date)</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/map-improvements</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">d9b7efc</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(plots): show a plot's details when it is clicked on the map, its owner named from the registry</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">30/11/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/map-improvements</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">b70eb67</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(plots): find a plot on the map by its beneficiary's legal document</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">30/11/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">48682d5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #6 from Soulware-Emergentes/feature/map-improvements</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/map improvements</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">30/11/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheets</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">d4dd9a1</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">style(forms): draw every dropdown's chevron inset from its border</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The browser's own arrow sat pressed against the right border. Selects now draw a chevron 1rem in, the same inset as their text, and keep their text clear of it.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheets</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">cf38a97</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">refactor(plots): share the basemap and design-token colours between maps</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheets</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">31e2f85</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(beneficiaries): name the holders of several documents in one registry lookup</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheets</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ea922f8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): list field sheets and review them against their scan</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Field sheets are listed a page at a time, filtered by code, task, status and submission dates. A general management assistant opens a delivered one beside its PDF, confirms what it states and approves or rejects it; anyone else sees it as it stands: not evaluated yet, or its evaluation once approved.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheets</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">235e0de</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): hand field sheets in from the field agent's follow-up visits in poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A field agent lists the follow-up visits poi plans for them, with each beneficiary's name from the registry, and opens the upload screen from a pending one, or from the field sheets list to pick a visit there. The screen shows the visit's beneficiary and plot on a small map, and the attached PDF beside the form; a confirmation dialog reminds them to check it is legible, then uploads it. Back where they came from, a notice links to the submitted field sheet. Delivered and completed visits link to their field sheet's review instead.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">21f530a</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #7 from Soulware-Emergentes/feature/field-sheets</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/field sheets</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8b09892</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): confirm an approval in a dialog</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The note on what approving does moves from a banner under the form into a confirmation asked once the form is valid.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">54a3aa2</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): fill a review from the AI reading of its scan</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The review offers an AI summary button worded by the reading's status: generate it, wait while it is generated, apply it to the form or retry it. While generated, the field sheet is asked for again until the reading is over. A done reading fills the fields still blank, and each field shows whether it still says what was read from the PDF or was corrected.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">654b9d6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): show the poi follow-up visit a field sheet delivers in its review</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">So a reviewer can tell the field sheet records that visit: who it was planned for, by name from the registry, its description and status, and whether it was given to the field agent who submitted the field sheet. A lookup the registry refuses shows as an error, not as a beneficiary missing from it.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">7c59915</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(follow-ups): list every follow-up visit in poi to assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">An assistant reaches the follow-up visits too, sees every one in any status, can narrow them by activity as well, and reviews the field sheet delivered for each instead of uploading one.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">087f524</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix(field-sheets): go back from a review to the list it was opened from</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4525b9b</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #9 from Soulware-Emergentes/feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/field sheet reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-member-tasks</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">19bc7aa</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat: sign people into poi as members and proxy /api/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">After the sgt login, the BFF gets a poi token silently, like the beneficiarios one, asking to act as a member, so the web app can list the tasks the person is responsible for. The token is optional: someone without the member role still signs in.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">27e5abf</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #4 from Soulware-Emergentes/feature/poi-member-tasks</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat: sign people into poi as members and proxy /api/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-analyst-assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5331849</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat: sign general management assistants into poi as analysts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The poi role is asked for by the role the person acts as in sgt: a general management assistant acts as an analyst, to read every follow-up visit while reviewing field sheets; anyone else as a member.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">58aef88</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #5 from Soulware-Emergentes/feature/poi-analyst-assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat: sign general management assistants into poi as analysts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/follow-up-task-beneficiary-and-responsible</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">e56f054</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(security): recognize poi's member role</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A member is someone tasks may be assigned to; acting as one, a person reads only the tasks they are responsible for.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/follow-up-task-beneficiary-and-responsible</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4d36293</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(tasks): follow-ups name their beneficiary's legal document and a responsible person, read per kind and per caller</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A beneficiary follow-up names the beneficiary by legal document instead of a registry id, and every task names the person responsible for carrying it out (V6 migration).<br>Tasks of every kind stay listed under /api/v1/tasks with what every kind has, for poi's own dashboard. Each kind gets its own resource with what it adds: /api/v1/beneficiary-follow-ups defines follow-ups and lists and reads them with their beneficiary.<br>Planners and analysts see every task and may narrow it to one responsible person; a member sees only their own, and another person's reads as not found.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">07c848a</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #3 from Soulware-Emergentes/feature/follow-up-task-beneficiary-and-responsible</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/follow up task beneficiary and responsible</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-member-role</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">f8eac6c</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(seed): give every dev person poi's member role and let sgt's BFF reach poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A member may have tasks planned for them in poi. The role is held through an Everyone group every person belongs to, and sgt-bff-dev may now ask for a poi-api-dev token acting as a member.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-member-role</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">d8ace2b</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix(hub): put a client on the hub only for a role on its own application's API</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A client reaching another application's API, as sgt's BFF reaches poi, no longer shows to someone whose only role is on that other API.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">71ea91d</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #8 from Soulware-Emergentes/feature/poi-member-role</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/poi member role</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-analyst-assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4bcd664</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(seed): let general management assistants read poi as analysts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Reviewing a field sheet means checking it against the follow-up visit it delivers, whoever was given it, and a member reads only their own; an analyst reads every one.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-analyst-assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">be4966e</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(seed): let general management assistants look up beneficiaries</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Reviewing a field sheet names the beneficiary its follow-up visit was planned for, from the registry.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">00c599e</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #9 from Soulware-Emergentes/feature/poi-analyst-assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/poi analyst assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/garage-scan-store</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">99ee2c3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore(scans): run the local scan store on Garage instead of MinIO</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">MinIO's community edition is archived. scripts/scans/start-garage.sh starts a single-node Garage in Docker, creates the field-sheets bucket, imports the dev key .env.example names and lets the web app's origin upload and open scans. sgt's S3 client is unchanged; only its configuration moves.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">7233ff3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #7 from Soulware-Emergentes/feature/garage-scan-store</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore(scans): run the local scan store on Garage instead of MinIO</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">d630c94</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): read each submitted field sheet's scan with a vision model</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Submitting a field sheet starts the reading of its scan: an OpenAI-compatible vision model reads the beneficiary's document, the evaluation and securement dates and the supplies used. The reading's progress is a sealed value object (NotRequested, Started with its attempts, Done with the reading, Failed), retried automatically up to three times. Field sheets submitted before readings existed are left NotRequested.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">013e182</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): show a field sheet's reading in its detail</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The detail answers where the reading of the scan stands, how many attempts it made while under way, and once done what the scan was read to say, so the reviewer can start from it. The field sheets page does not carry it.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">66bef38</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): let assistants request a field sheet's reading again</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A general management assistant starts the reading by hand when it failed, or for a field sheet submitted before scans were read; a reading under way or done is not requested again.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">e94a730</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #8 from Soulware-Emergentes/feature/field-sheet-reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/field sheet reading</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">448a8de</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore: initial Android project setup</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">01/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">c5f9d96</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #8 from Soulware-Emergentes/develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/sgt-mobile-client</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">d878cfb</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(identityprovider): register sgt's mobile app, signed in through the BFF on its deep link</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/plans</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">64647e9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore: initial commit</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">20328d4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore: initial commit</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">c0f90c5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #10 from Soulware-Emergentes/develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-anchoring</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">88f718e</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): fingerprint scans on submission and anchor them on the blockchain</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A field sheet's scanned PDF is fingerprinted with SHA-256 as it is submitted, streamed from the object store. A scheduled job anchors the fingerprints not yet anchored as one batch: the root of their Merkle tree goes into the data of a transaction on an Ethereum chain, set by its RPC URL and the key of the account that pays for it. A second job tracks each batch sent until the chain mines or drops it, and the field sheets of a dropped batch are anchored again.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-anchoring</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">9ca392c</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): refuse approving a field sheet whose scan changed after submission</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Approving fingerprints the scan again and refuses with 422 when it no longer matches the fingerprint taken at submission. A field sheet submitted before scans were fingerprinted has nothing to compare against and is approved unchecked.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-anchoring</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">d20c5f0</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): check a field sheet's scan integrity against its fingerprint and the blockchain</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">GET /field-sheets/{id}/integrity fingerprints the scan as the store holds it now and compares it with the one taken at submission. Once its batch is mined, it also rebuilds the batch's root from the fingerprints sgt recorded and compares it with the root the transaction left on the chain, which catches a record altered in sgt's own database. A field sheet's detail shows its fingerprint and the anchoring of it.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-integrity</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">75dfc9e</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): show whether a field sheet's scan is intact and anchored on the blockchain</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Beside the PDF, a badge says whether the scan is still the one submitted and how far its fingerprint has been recorded on the blockchain: not yet, being recorded, verified or contradicted. A scan altered since submission, or one submitted before fingerprints were taken, says so instead. Once mined, the block and its date show, with a link to the transaction where the chain has an explorer.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">88c1ac6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #11 from Soulware-Emergentes/feature/field-sheet-integrity</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): show whether a field sheet's scan is intact and a…</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-anchoring</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">69bed6c</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">test(field-sheets): wait for an anchoring transaction's receipt before reading it as mined</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Anvil mines each transaction as it arrives, but on a slower machine its receipt is not served yet when asked for right after sending, so the transaction still reads as sent.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">bb0c91b</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #9 from Soulware-Emergentes/feature/field-sheet-anchoring</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/field sheet anchoring</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/i18n</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">644b4f6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(shell): replace the session view with an account panel to switch language and sign out</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The foot of the sidebar shows who is signed in, by name and by the role they act as, translated in the app, with a switch between English and Spanish that applies at once, and an icon to sign out. The view listing the tokens' claims goes, and anyone but a field agent lands on the field sheets instead.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/i18n</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">af2d569</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): show a reviewed field sheet's confirmed evaluation as tiles and a supplies table</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The beneficiary document and the two dates sit in tiles with their read marks beside the label, and the supplies in a table of name, amount and unit, under a heading that says when it was reviewed.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/i18n</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ea9304f</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): fit a field sheet's review to the screen, actions and status note in the header</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Back, reject and approve move up beside the title, and what the status means moves from a banner into a note under an info button by the status badge, so both cards reach the foot of the screen. On a wide screen the page no longer grows past it: the evaluation card scrolls inside itself when its data runs longer.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/i18n</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">2249175</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(field-sheets): say a rejected field sheet has no evaluation instead of awaiting one</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A rejected field sheet showed the placeholder of one not reviewed yet. It now says it was rejected, when, and that a corrected evaluation comes in as a new field sheet for the same task.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/i18n</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">05f8e8a</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(shell): turn the sidebar into a drawer on small screens</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Below the md breakpoint a top bar with a menu button takes the sidebar's place, and the sidebar opens over the view as a drawer, always expanded. It closes from its own button, the backdrop, Escape, or on moving to another view.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">15b113d</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #12 from Soulware-Emergentes/feature/i18n</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/i18n</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ae9cb4c</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #13 from Soulware-Emergentes/develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/whole-plan-registration</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ca673b7</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(plans): register a plan whole, with its objectives and activities, in one request</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/whole-plan-registration</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">049d9ee</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(tasks): plan generic tasks, with no beneficiary, alongside follow-ups</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/whole-plan-registration</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ca21d14</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore(db): add a realistic dataset of the 2026-2030 plan and its tasks</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/plans</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6a28388</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore(app): set up DEPRO's design tokens, translations tooling and the BFF proxy</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/plans</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">e8b42a8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(identity): sign people in with staff through the BFF, in their language, and hold them in a shell while their session lasts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/plans</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">153d8c9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(plans): show every registered plan as a tree and let planners register one from its workbook</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/plans</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">01ad951</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(dashboard): show how a plan is going against its targets, where its tasks stand and how deliveries come in</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">53a6860</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(bff): log people into poi with staff and call poi's API for them, holding only a session cookie in the browser</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6d9b555</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore(deploy): add a Dockerfile and Render blueprint for the BFF</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">c2ae7c9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(bff): sign someone holding several poi roles in as the one that allows the most</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">348a77f</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #4 from Soulware-Emergentes/feature/whole-plan-registration</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/whole plan registration</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">edf0354</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #1 from Soulware-Emergentes/feature/plans</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/plans</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">055d757</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #1 from Soulware-Emergentes/feature/bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">7586b36</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">test(identity): refuse the beneficiary registry to someone holding only poi's member role</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">General management assistants now look up beneficiaries, so the one this test logged in no longer had no role there.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">cc7dc84</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(seed): log people into poi through its BFF, a confidential client like sgt's</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">648939e</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(hub): open poi from the hub only for the roles it serves, not the member role everyone holds</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">f209870</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">chore(db): add a realistic dataset of poi's and sgt's people and registrations</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">f43fb8b</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #10 from Soulware-Emergentes/feature/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Feature/poi bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">a586b2d</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #2 from Soulware-Emergentes/develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix/map-field-agents-only</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">61695d4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix(plots): show the plot map to field agents only, as sgt only answers them</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">9b62b8f</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #14 from Soulware-Emergentes/fix/map-field-agents-only</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix(plots): show the plot map to field agents only, as sgt only answe…</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix/field-sheets-seen-by-their-agent</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">0e8a33a</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix(field-sheets): let a field agent read only the field sheets they submitted, as poi does with its tasks</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">develop</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3e220a4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge pull request #10 from Soulware-Emergentes/fix/field-sheets-seen-by-their-agent</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">fix(field-sheets): let a field agent read only the field sheets they …</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">7ad68f9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge remote-tracking branch 'origin/develop'</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">25bc9dc</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge remote-tracking branch 'origin/develop'</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">f017b04</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge remote-tracking branch 'origin/develop'</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">2139eea</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge remote-tracking branch 'origin/develop'</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">115ce72</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge remote-tracking branch 'origin/develop'</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/web-application</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">main</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">e3c7067</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Merge remote-tracking branch 'origin/develop'</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">03/12/2026</td>
            </tr>
        </tbody>
    </table>
</div>
