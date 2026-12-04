En el Sprint 2 las pruebas automatizadas acompañaron los cambios de SGT, POI, Staff, el BFF de la aplicación web y la nueva aplicación web de POI con su BFF. Beneficiarios no tuvo cambios, por lo que su suite se mantiene como al cierre del Sprint 1. Las herramientas son las mismas del sprint anterior: JUnit 5 para las pruebas unitarias, y Spring Boot Test con MockMvc y Testcontainers para las de integración, ejecutadas por Maven con Surefire y Failsafe. Los dos BFF ejecutan sus pruebas con bun test, y la aplicación web de POI con ng test.

Las pruebas que se agregaron o modificaron durante el sprint se reparten así:
- SGT: cierra con 93 pruebas unitarias y 74 de integración, frente a 53 y 56 al cierre del Sprint 1. Se agregaron las clases VisionModelFieldSheetReaderTest, AnchorBatchTest, MerkleFingerprintTreeTest, AnchoringIT y EthereumBlockchainIT, y se ampliaron las pruebas de la ficha a su lectura y a la huella de su PDF.
- POI: cierra con 65 pruebas unitarias y 50 de integración, frente a 60 y 38 al cierre del Sprint 1. Se agregó la clase BeneficiaryFollowUpControllerIT, se adaptaron las pruebas existentes al beneficiario por documento legal y a la persona responsable de cada tarea, y las pruebas de planes pasaron al registro del plan entero.
- Staff: dos pruebas de integración nuevas en IdentityProviderIT, y las existentes adaptadas al cliente confidencial poi-bff-dev.
- BFF: 21 pruebas, tres más que al cierre del Sprint 1, y una prueba existente ampliada al token de POI.
- BFF de POI: 19 pruebas.
- Aplicación web de POI: 7 pruebas, 6 de ellas sobre la lectura del libro del plan.

La siguiente tabla relaciona las pruebas unitarias modificadas con las clases que prueban y los comportamientos que se agregaron, junto con el total de casos de cada clase.

<div style="width: 100%; margin: 0 auto; font-family: Arial, sans-serif; font-size: 12px;">
    <table style="width: 100%; border-collapse: collapse; border: 1px solid #333;">
        <thead>
            <tr>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Repositorio</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Clase de prueba</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Clases probadas</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Comportamientos verificados</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Casos</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlanningAggregatesTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">BeneficiaryFollowUpTask, Plan</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un seguimiento de beneficiario se define con su beneficiario, identificado por su documento legal, y con una persona responsable; definirlo sin beneficiario o sin responsable se rechaza. Un plan se registra entero, con al menos un objetivo y cada objetivo con al menos una actividad, y numera sus objetivos y actividades en el orden recibido.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">36</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlanningValueObjectsTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">BeneficiaryLegalDocument, PersonId</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un documento legal indica su tipo y un DNI tiene ocho dígitos. Dos documentos que nombran al mismo beneficiario son iguales. Una persona se identifica por su identidad en Staff.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">7</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheetTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheet</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una ficha se envía con la huella de su PDF y empieza la lectura de su escaneo. Un intento leído termina la lectura y uno fallido inicia el siguiente hasta agotar tres; una lectura fallida, o nunca pedida, se vuelve a pedir a mano. No se aprueba una ficha cuyo PDF cambió desde su envío.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">35</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">VisionModelFieldSheetReaderTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">VisionModelFieldSheetReader</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El PDF se envía como imágenes al modelo configurado. Lo que el modelo lee es la lectura, y un campo que no se sostiene se deja vacío en lugar de adivinarlo. Una respuesta que no es JSON o un archivo que no es PDF no leen nada, y un modelo o un almacén inalcanzables cuentan como un intento fallido.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">10</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">AnchorBatchTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">AnchorBatch</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un lote se envía esperando a ser minado y ancla al menos una huella, cada ficha una vez. Una transacción minada lo confirma y una revertida lo falla. Una transacción que la cadena no conoce se espera, y pasado un tiempo se da por descartada.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">MerkleFingerprintTreeTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">MerkleFingerprintTree</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una sola huella es su propia hoja y dos se emparejan. La última de un nivel impar sube sin pareja. Reordenar el lote o repetir la huella impar cambia la raíz.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi-web</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">plan-workbook.spec.ts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">readPlanWorkbook, planTemplate</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Los objetivos se leen por su número y sus actividades en el orden de sus filas, y las filas vacías se omiten. Cada problema se informa con la fila en que está; un objetivo necesita al menos una actividad y el libro necesita sus dos hojas. La plantilla descargada se lee como un plan válido.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
            </tr>
        </tbody>
    </table>
</div>

Las pruebas de integración recorren las APIs como lo haría un cliente, con tokens emitidos por Staff y datos guardados en PostgreSQL. La siguiente tabla describe lo que verifican las clases nuevas o modificadas durante el sprint, sus historias de usuario y el total de casos de cada clase.

<div style="width: 100%; margin: 0 auto; font-family: Arial, sans-serif; font-size: 12px;">
    <table style="width: 100%; border-collapse: collapse; border: 1px solid #333;">
        <thead>
            <tr>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Repositorio</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Clase de prueba</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Comportamientos verificados</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">User Story</th>
                <th style="border: 1px solid #333; padding: 8px 10px; text-align: left;">Casos</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">BeneficiaryFollowUpControllerIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un miembro lista sus propios seguimientos con el beneficiario de cada uno y los encuentra por el documento del beneficiario. Un planificador lista los seguimientos de todos o los de una persona. Un miembro lee su propio seguimiento pero no el de otra persona, y un servicio no puede leer seguimientos.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-3, SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">TaskControllerIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una tarea se lee con los datos comunes a todo tipo de tarea. Un miembro lista solo las tareas de las que es responsable, un planificador lista todas o las de una persona, y listar tareas sin actuar en ningún rol se rechaza.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">21</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">TasksPageIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Las tareas de una persona son aquellas de las que es responsable.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheetControllerIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una ficha entregada muestra lo que se leyó de su escaneo. No se aprueba una ficha cuyo PDF cambió desde su envío. Una lectura en curso no se vuelve a pedir, y un agente de campo no la pide.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5, SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">16</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheetDeliveryFlowIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una entrega aceptada hace leer el escaneo para el revisor, cualquiera sea la respuesta de POI, y una lectura cuyos intentos fallan todos queda en espera hasta que se pida otra vez.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">9</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">AnchoringIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una ficha queda sin anclar hasta que un lote la ancla, y vuelve a anclarse si solo la ancló un lote fallido. El lote registra la raíz de sus huellas y, al minarse, se muestra confirmado en sus fichas. Un PDF sin cambios que la cadena respalda está íntegro; uno cambiado no lo está, y una raíz que la cadena no registra no respalda nada.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">EthereumBlockchainIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Contra una cadena Anvil en Testcontainers, una raíz anclada se lee de vuelta una vez minada, una transacción que la cadena nunca vio le es desconocida y una raíz registrada desde otra cuenta no respalda nada.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlanningTreeIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un plan se registra entero y se responde con su árbol, numerado en el orden recibido. Un plan sin objetivos o un objetivo sin actividades se rechazan, y solo un planificador registra planes. Las tareas se numeran bajo la actividad del plan registrado.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">IdentityProviderIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El BFF de SGT inicia sesión en POI con un agente de campo como miembro. Un rol en la API de otra aplicación a la que accede un cliente no lo pone en el hub.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-3</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">41</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">app.test.ts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Tras iniciar sesión en SGT, el BFF obtiene en silencio un token del padrón de beneficiarios y uno de POI como miembro, y lleva a la persona a donde se dirigía. Sin un rol en POI la persona igual inicia sesión, sin token para POI. Una asistente de gerencia general obtiene su token de POI como analista.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-3, SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">21</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi-bff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">app.test.ts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El BFF de POI pide a Staff el rol con el que la persona eligió actuar y rechaza uno mal formado, y entrega al navegador solo una cookie de sesión y el token CSRF. Reenvía a POI el token de la persona sin las cookies del navegador, rechaza un cambio sin el token CSRF, renueva el token por vencer y cierra la sesión en Staff.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">19</td>
            </tr>
        </tbody>
    </table>
</div>

Las pruebas viven en la carpeta src/test de cada servicio, en src/app.test.ts de cada BFF y junto a cada componente de la aplicación web de POI:
- [https://github.com/Soulware-Emergentes/sgt](https://github.com/Soulware-Emergentes/sgt)
- [https://github.com/Soulware-Emergentes/poi](https://github.com/Soulware-Emergentes/poi)
- [https://github.com/Soulware-Emergentes/staff](https://github.com/Soulware-Emergentes/staff)
- [https://github.com/Soulware-Emergentes/backend-for-frontend](https://github.com/Soulware-Emergentes/backend-for-frontend)
- [https://github.com/Soulware-Emergentes/poi-bff](https://github.com/Soulware-Emergentes/poi-bff)
- [https://github.com/Soulware-Emergentes/poi-web](https://github.com/Soulware-Emergentes/poi-web)

La siguiente tabla reúne los commits de cada repositorio que agregaron o modificaron pruebas durante el sprint.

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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-member-tasks</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">19bc7aa</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat: sign people into poi as members and proxy /api/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">After the sgt login, the BFF gets a poi token silently, like the beneficiarios one, asking to act as a member, so the web app can list the tasks the person is responsible for. The token is optional: someone without the member role still signs in.</td>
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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-analyst-assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5331849</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat: sign general management assistants into poi as analysts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The poi role is asked for by the role the person acts as in sgt: a general management assistant acts as an analyst, to read every follow-up visit while reviewing field sheets; anyone else as a member.</td>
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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">c2ae7c9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(bff): sign someone holding several poi roles in as the one that allows the most</td>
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
        </tbody>
    </table>
</div>
