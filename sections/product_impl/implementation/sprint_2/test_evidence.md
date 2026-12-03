En el Sprint 2 las pruebas automatizadas acompañaron las funciones nuevas de SGT, POI y Staff, y se sumaron las del BFF y de la aplicación móvil. Los servicios web mantienen la organización del Sprint 1. Las pruebas unitarias se ejecutan con JUnit 5 y no necesitan base de datos. Las de integración levantan la aplicación completa con Spring Boot Test, llaman a la API con MockMvc y usan una base PostgreSQL real que Testcontainers crea para cada ejecución. Para el anclaje de fichas, Testcontainers levanta además un nodo Anvil, una cadena Ethereum local que mina cada transacción al recibirla. La lectura con el modelo de visión se prueba sin llamar a un modelo real, simulando sus respuestas.

Maven sigue ejecutando las unitarias con Surefire (mvnw test) y las de integración con Failsafe (mvnw verify), y el workflow de GitHub Actions de cada servicio corre la suite antes de integrar un cambio. El BFF ejecuta sus pruebas con bun test contra un Staff y unas APIs simulados. La aplicación móvil ejecuta sus pruebas unitarias con JUnit 4 mediante Gradle (gradlew test).

Al cierre del sprint los repositorios suman estas pruebas:
- SGT: 92 unitarias y 74 de integración, 39 y 18 más que al cierre del Sprint 1.
- POI: 64 unitarias y 50 de integración, 4 y 12 más que al cierre del Sprint 1.
- Staff: 22 unitarias y 58 de integración, 3 de integración más que antes del sprint.
- BFF: 21 pruebas de sus flujos de inicio de sesión, llamadas a las APIs y cierre de sesión.
- Aplicación móvil: 41 pruebas unitarias y 1 prueba instrumentada de ejemplo.
- Beneficiarios y la aplicación web no cambiaron sus pruebas en este sprint.

La siguiente tabla relaciona las pruebas unitarias nuevas o modificadas en el sprint con las clases que prueban y los comportamientos que verifican.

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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheetTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheet</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Al enviarse, la ficha guarda la huella de su escaneo y empieza la lectura, que cuenta al menos un intento. Un intento fallido da paso al siguiente, y la lectura falla cuando se agotan todos. Una lectura fallida se puede pedir de nuevo a mano, una en curso o terminada no, y una ficha enviada antes de que existieran las lecturas se lee a pedido. El resultado de una lectura que no está en curso no cambia nada, y una lectura terminada guarda lo leído sin tocar lo que confirmó la revisión, aunque termine después de ella. Un escaneo que cambió desde su envío no se aprueba, y una ficha enviada antes de que se tomaran huellas se aprueba sin comprobarla.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">35 (16 nuevos)</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">AnchorBatchTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">AnchorBatch</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un lote se envía esperando a ser minado, ancla al menos una ficha y cada ficha una sola vez. Una transacción minada confirma el lote y una revertida lo hace fallar, y un lote que ya no está enviado se queda donde está. Una transacción que la cadena todavía no conoce se espera, y si sigue sin conocerla se da por descartada.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">MerkleFingerprintTreeTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">MerkleFingerprintTree</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una sola huella es su propia hoja y dos huellas se emparejan. La última huella de un nivel impar sube sin pareja. Reordenar el lote o repetir la huella impar cambia la raíz.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">VisionModelFieldSheetReaderTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">VisionModelFieldSheetReader</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El escaneo se envía como imágenes al modelo configurado, y a un modelo local no se le envía clave. Lo que el modelo lee es la lectura, lo que no se sostiene se deja fuera en lugar de adivinarse y una respuesta envuelta en texto se lee igual. Una respuesta que no es JSON, un escaneo que no es PDF o uno que ya no está en el almacén no producen lectura. Un modelo o un almacén fuera de alcance cuentan como un intento fallido.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">10</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlanningAggregatesTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Plan, Objective, Activity, Task</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un plan se registra con al menos un objetivo y un objetivo con al menos una actividad, numerados en el orden en que se dan. Una visita de seguimiento tiene una persona responsable.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">36</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlanningValueObjectsTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">BeneficiaryLegalDocument, PersonId</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un DNI tiene ocho dígitos, un documento legal indica su tipo y dos documentos del mismo beneficiario son iguales. Una persona se identifica por su identidad en Staff.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">7</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">LegalDocumentTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">LegalDocument</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un DNI lleva exactamente ocho dígitos, un carné de extranjería de nueve a doce letras o dígitos y un pasaporte de seis a doce.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">IdentityServiceTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">IdentityService</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Reconoce a un agente de campo con sesión iniciada y rechaza a quien no lo es, cerrando su sesión. Al cerrar sesión borra el usuario local y la sesión guardada, y después ya no reconoce a nadie.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ResourceAccessTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">StaffSessionStore, StaffPlotRegistry, SgtPlotsApi, BeneficiariesApi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Cada API recibe su propio token y los mosaicos del mapa ninguno. El registro usa la ruta directa y conserva los ids de los terrenos superpuestos. Un permiso vencido del padrón deja activa la sesión de SGT, y se rechaza un usuario del padrón distinto al de la sesión.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlotUseCasesTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">RegisterPlot, CheckCrossings, LoadStationFile</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un terreno que SGT registra se suma a los registrados en la sesión, y uno que SGT rechaza por superposición queda como borrador e indica con qué terrenos se superpone. Encuentra los terrenos que el borrador parece cruzar y sigue mostrando el borrador si no puede leer los de alrededor. Arma un perímetro desde el archivo de la estación total y rechaza uno con menos puntos de los necesarios, uno que no es de una estación total o uno más grande que el límite.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">OverlapDetectorTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">OverlapDetector</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Detecta un terreno que cruza a otro, que está dentro de otro o que coincide exactamente con otro. Deja pasar, como SGT, terrenos que solo comparten un borde o una esquina, o que están lejos.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PerimeterTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Perimeter, StationFileParser, UtmProjection</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Lee los puntos de un archivo PNEZD saltando su cabecera, separados por punto y coma, tabulaciones o espacios, y no lee nada de un archivo que no es de una estación total. Calcula el área con la fórmula del área de Gauss, igual que la aplicación web, cierra el perímetro solo con tres puntos o más y ubica un punto de la zona 18S donde lo hace la aplicación web.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">7</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlotCellsTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlotCells</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">La vista del país pide terrenos antes de que se vean los contornos, y acercarse más allá del umbral mantiene las mismas celdas. Las celdas hijas reutilizan a un padre completo y reciente sin repetir terrenos, y un padre parcial se muestra pero no cubre la petición de una hija.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">RegisterPlotViewModelTest</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">RegisterPlotViewModel</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un beneficiario sin terreno en SGT puede continuar, y uno que ya tiene terreno se queda en el paso del documento. Un documento que no está en el padrón nunca consulta la propiedad, y un 404 ajeno falla la validación en lugar de aceptar al beneficiario. Un duplicado al registrar vuelve al paso del documento y conserva el archivo del levantamiento.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
            </tr>
        </tbody>
    </table>
</div>

Las pruebas de integración recorren cada API como lo haría un cliente, con tokens emitidos por Staff y datos guardados en PostgreSQL. La siguiente tabla relaciona las que se agregaron o ampliaron en el sprint con las historias de usuario que respaldan.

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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheetControllerIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El detalle de una ficha entregada muestra lo que se leyó de su escaneo. Una lectura en curso no se vuelve a pedir y un agente de campo no puede pedirla. Una ficha cuyo escaneo cambió desde su envío no se aprueba.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5, SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">16</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">FieldSheetDeliveryFlowIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Cuando POI acepta una entrega, el escaneo se lee para el revisor, y se lee sea cual sea la respuesta de POI. Una lectura cuyos intentos fallan todos se abandona hasta que se pide de nuevo.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-5</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">9</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">AnchoringIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una ficha queda sin anclar hasta que un lote la ancla, y el lote guarda la raíz de sus huellas. Una ficha que solo ancló un lote fallido se vuelve a anclar, y un lote minado aparece como confirmado en sus fichas. Un escaneo sin cambios que la cadena respalda está íntegro y uno cambiado no. Una raíz que la cadena no registra no respalda nada, y una ficha sin anclar no tiene nada que comprobar en la cadena.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">EthereumBlockchainIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Contra un nodo Anvil real levantado con Testcontainers, una raíz anclada se lee de vuelta una vez minada, una transacción que la cadena nunca vio le es desconocida y una raíz que grabó otra cuenta no respalda nada.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-6</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">3</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">BeneficiaryFollowUpControllerIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un miembro lista sus propias visitas de seguimiento con el beneficiario de cada una, y las visitas se encuentran por el documento del beneficiario. Un planificador lista las de todos o las de una persona. Un miembro lee su propia visita pero no la de otro, y un servicio no puede leerlas.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-3, SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">TaskControllerIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Una tarea se lee con los datos que tiene todo tipo de tarea. Un miembro lista solo las tareas de las que es responsable, un planificador lista todas o las de una persona, y listar sin actuar en ningún rol se rechaza.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">21</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">TasksPageIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Las tareas de una persona son las que tiene a su cargo.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">6</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">PlanningTreeIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Un plan se registra completo y responde con su árbol, y las tareas se numeran bajo la actividad del plan registrado. Se rechazan un plan sin objetivos, un objetivo sin actividades y una tarea bajo una actividad que no existe. Solo un planificador registra un plan.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-9</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">IdentityProviderIT</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">El BFF de SGT inicia la sesión de un agente de campo en POI como miembro. Un rol para el que una aplicación no abre la deja fuera del hub, y una asistente de gerencia general encuentra POI en el hub como analista. El padrón se niega a quien solo tiene el rol de miembro de POI.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8, SGT-10</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">42</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">app.test.ts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Con Staff y las APIs simulados, al iniciar sesión obtiene un token para SGT y en silencio uno para el padrón y otro para POI, como analista si la persona es asistente de gerencia general y como miembro si no. Sin rol en el padrón o en POI la persona igual inicia sesión. El navegador solo recibe una cookie de sesión que no puede leer y el token CSRF que debe devolver. Cada API recibe su propio token, un token por vencer se renueva sin que la persona lo note y sin sesión las APIs responden 401. Al cerrar sesión termina la sesión y envía al navegador a Staff.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">SGT-8, SGT-10, SGT-11</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">21</td>
            </tr>
        </tbody>
    </table>
</div>

Las pruebas viven en estas rutas de cada repositorio:
- [https://github.com/Soulware-Emergentes/sgt](https://github.com/Soulware-Emergentes/sgt), en src/test
- [https://github.com/Soulware-Emergentes/poi](https://github.com/Soulware-Emergentes/poi), en src/test
- [https://github.com/Soulware-Emergentes/staff](https://github.com/Soulware-Emergentes/staff), en src/test
- [https://github.com/Soulware-Emergentes/backend-for-frontend](https://github.com/Soulware-Emergentes/backend-for-frontend), en src/app.test.ts
- [https://github.com/Soulware-Emergentes/mobile-app](https://github.com/Soulware-Emergentes/mobile-app), en app/src/test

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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/backend-for-frontend</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/poi-analyst-assistants</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">5331849</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat: sign general management assistants into poi as analysts</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">The poi role is asked for by the role the person acts as in sgt: a general management assistant acts as an analyst, to read every follow-up visit while reviewing field sheets; anyone else as a member.</td>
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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">26a87ca</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(identity): single sign-on with staff through the BFF and the app's deep link</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">17afed2</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(beneficiaries): find a plot's owner in the beneficiary registry</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ec1946a</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(plots): register plots from the total station file, reviewed on a map</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">06096e1</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(shell): home, navigation and composition root</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">8e0ed87</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">refactor: rename the app to lat.soulware.sgt, after the organization's domain</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">59e5757</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(identity): sign in directly with Staff</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">b2198f4</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(plots): check ownership before registration</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
            <tr>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/mobile-app</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/mvp</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">201fb2e</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(map): show plot clusters and outlines</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/sgt</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/field-sheet-anchoring</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">69bed6c</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">test(field-sheets): wait for an anchoring transaction's receipt before reading it as mined</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Anvil mines each transaction as it arrives, but on a slower machine its receipt is not served yet when asked for right after sending, so the transaction still reads as sent.</td>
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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/whole-plan-registration</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">ca673b7</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(plans): register a plan whole, with its objectives and activities, in one request</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">-</td>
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
        </tbody>
    </table>
</div>
