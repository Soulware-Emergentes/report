Durante el Sprint 2 la documentación OpenAPI de POI incorporó el recurso de seguimientos de beneficiarios y los cambios en el listado de tareas. Como en el Sprint 1, la documentación se genera con springdoc y se consulta en Swagger UI.

<div style="width: 100%; margin: 14px auto 20px; font-family: Arial, sans-serif; font-size: 11px; line-height: 1.4;">
    <table style="width: 100%; table-layout: fixed; border-collapse: collapse; border: 1px solid #333; break-inside: auto; page-break-inside: auto;">
        <colgroup><col style="width: 16%;"><col style="width: 49%;"><col style="width: 35%;"></colgroup>
        <thead style="display: table-header-group;">
            <tr style="break-inside: avoid; page-break-inside: avoid;">
                <th scope="col" style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">Servicio</th>
                <th scope="col" style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">Documentación</th>
                <th scope="col" style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">Repositorio</th>
            </tr>
        </thead>
        <tbody>
            <tr style="break-inside: avoid; page-break-inside: avoid;">
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">/swagger-ui/index.html</code><br><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">/v3/api-docs</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><a href="https://github.com/Soulware-Emergentes/poi">Soulware-Emergentes/poi</a></td>
            </tr>
        </tbody>
    </table>
</div>

Las operaciones requieren un token emitido por Staff para la audiencia de POI. Un planificador, un analista o un administrador ve todas las tareas, mientras que una persona que actúa como miembro ve solo aquellas de las que es responsable.

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/services/01-poi-openapi.png" alt="Swagger UI de POI: operaciones de seguimientos de beneficiarios." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Swagger UI de POI: operaciones de seguimientos de beneficiarios.</p>
</div>

<div style="width: 100%; margin: 14px auto 20px; font-family: Arial, sans-serif; font-size: 11px; line-height: 1.4;">
    <table style="width: 100%; table-layout: fixed; border-collapse: collapse; border: 1px solid #333; break-inside: auto; page-break-inside: auto;">
        <colgroup><col style="width: 31%;"><col style="width: 41%;"><col style="width: 28%;"></colgroup>
        <thead style="display: table-header-group;">
            <tr style="break-inside: avoid; page-break-inside: avoid;">
                <th scope="col" style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">Acción HTTP y endpoint</th>
                <th scope="col" style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">Parámetros y solicitud</th>
                <th scope="col" style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">Respuesta documentada</th>
            </tr>
        </thead>
        <tbody>
            <tr style="break-inside: avoid; page-break-inside: avoid;">
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">GET /api/v1/beneficiary-follow-ups</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">status</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">code</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">activityCode</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">beneficiaryDocumentNumber</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">responsibleId</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">sort</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">direction</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">page</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">size</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">200 OK</code> con una página de seguimientos</td>
            </tr>
            <tr style="break-inside: avoid; page-break-inside: avoid;">
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">POST /api/v1/beneficiary-follow-ups</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;">Cuerpo JSON con <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">activityId</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">description</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">beneficiaryDocumentType</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">beneficiaryDocumentNumber</code> y <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">responsibleId</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">201 Created</code> con el seguimiento definido</td>
            </tr>
            <tr style="break-inside: avoid; page-break-inside: avoid;">
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">GET /api/v1/beneficiary-follow-ups/{code}</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">code</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">200 OK</code> con el seguimiento y su beneficiario</td>
            </tr>
            <tr style="break-inside: avoid; page-break-inside: avoid;">
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">GET /api/v1/tasks</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">status</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">code</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">activityCode</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">responsibleId</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">sort</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">direction</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">page</code>, <code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">size</code></td>
                <td style="border: 1px solid #333; padding: 8px 10px; text-align: left; vertical-align: top; overflow-wrap: anywhere; word-break: normal;"><code style="font-size: inherit; white-space: normal; overflow-wrap: anywhere;">200 OK</code> con una página de tareas de todo tipo</td>
            </tr>
        </tbody>
    </table>
</div>

La definición de un seguimiento recibe la actividad a la que pertenece, su descripción, el documento legal del beneficiario y el identificador en Staff de la persona responsable:

<pre><code>{
  &quot;activityId&quot;: &quot;3f8a2c1e-7b4d-4e9a-a1c2-5d6e7f8a9b0c&quot;,
  &quot;description&quot;: &quot;Plot follow-up visit&quot;,
  &quot;beneficiaryDocumentType&quot;: &quot;DNI&quot;,
  &quot;beneficiaryDocumentNumber&quot;: &quot;49407359&quot;,
  &quot;responsibleId&quot;: &quot;7b3f2a10-5c4d-4e8f-9a1b-2c3d4e5f6a70&quot;
}</code></pre>

<div style="margin: 18px 0; text-align: center; break-inside: avoid; page-break-inside: avoid;">
    <img src="./assets/product_impl/sprint-2/services/02-poi-follow-ups-response.png" alt="Respuesta del listado de seguimientos de beneficiarios para un miembro." style="display: block; width: auto; height: auto; max-width: 100%; max-height: 105mm; margin: 0 auto; break-inside: avoid; page-break-inside: avoid;">
    <p style="margin: 8px 0 0; font-family: Arial, sans-serif; font-size: 12px; line-height: 1.4;">Respuesta del listado de seguimientos de beneficiarios para un miembro.</p>
</div>

La siguiente tabla reúne el commit que documentó estos cambios.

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
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">Soulware-Emergentes/poi</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feature/follow-up-task-beneficiary-and-responsible</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">4d36293</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">feat(tasks): follow-ups name their beneficiary's legal document and a responsible person, read per kind and per caller</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">A beneficiary follow-up names the beneficiary by legal document instead of a registry id, and every task names the person responsible for carrying it out (V6 migration).<br>Tasks of every kind stay listed under /api/v1/tasks with what every kind has, for poi's own dashboard. Each kind gets its own resource with what it adds: /api/v1/beneficiary-follow-ups defines follow-ups and lists and reads them with their beneficiary.<br>Planners and analysts see every task and may narrow it to one responsible person; a member sees only their own, and another person's reads as not found.</td>
                <td style="border: 1px solid #333; padding: 8px 10px; vertical-align: top; text-align: left;">02/12/2026</td>
            </tr>
        </tbody>
    </table>
</div>
