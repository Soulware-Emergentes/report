La capa de infraestructura implementa los puertos del dominio y de la aplicación contra cinco sistemas: la base de datos PostgreSQL de sgt, el almacén de objetos compatible con S3 que guarda los PDF, la API REST de poi, el modelo de visión que lee los PDF y la cadena de bloques en la que se anclan sus huellas.

<div style="width: 100%; overflow-x: auto;">
<table style="width: 100%; border-collapse: collapse; border: 1px solid #333; font-family: Arial, sans-serif; font-size: 12px; table-layout: fixed; overflow-wrap: anywhere; word-break: break-word;">
    <thead>
        <tr>
            <th style="border: 1px solid #333; padding: 6px 8px; text-align: left; width: 21%;">Clase</th>
            <th style="border: 1px solid #333; padding: 6px 8px; text-align: left; width: 13%;">Categoría</th>
            <th style="border: 1px solid #333; padding: 6px 8px; text-align: left; width: 16%;">Propósito</th>
            <th style="border: 1px solid #333; padding: 6px 8px; text-align: left; width: 25%;">Atributos</th>
            <th style="border: 1px solid #333; padding: 6px 8px; text-align: left; width: 25%;">Métodos</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JpaFieldSheetRepositoryAdapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Repository Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa FieldSheetRepository con JPA, traduciendo entre el agregado y su entidad.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- jpaRepository: FieldSheetJpaRepository</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ save(fieldSheet): FieldSheet<br>+ getById(id): FieldSheet<br>+ findLastSubmittedIn(year): Optional&lt;FieldSheet&gt;</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">FieldSheetEntity</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JPA Entity</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Fila de la tabla field_sheets con sus insumos confirmados y leídos.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">id, code, taskCode, status<br>beneficiaryDocumentType, beneficiaryDocumentNumber<br>evaluationDate, securementDate<br>reading: ReadingColumns<br>scanKey, scanSize, scanFingerprint<br>submittedBy, submissionDate, reviewedBy, reviewDate<br>supplies, readSupplies: List&lt;SupplyRow&gt;</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Getters</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">SupplyRow</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JPA Embeddable</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Fila de las tablas field_sheet_supplies y field_sheet_read_supplies.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">name: String<br>amount: BigDecimal<br>unit: String</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Getters</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">ReadingColumns</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Record</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Agrupa las columnas de field_sheets que guardan la lectura automática y los insumos leídos, para pasarlas entre el adaptador y la entidad.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">status: String<br>attempts: Integer<br>beneficiaryDocumentType, beneficiaryDocumentNumber<br>evaluationDate, securementDate<br>supplies: List&lt;SupplyRow&gt;</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Ninguno</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">FieldSheetJpaRepository</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Spring Data Repository</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Acceso JPA a field_sheets.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Ninguno</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Métodos derivados de JpaRepository</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JdbcFieldSheetProjection</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Projection Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa FieldSheetProjection con consultas SQL sobre field_sheets, sus insumos y los lotes que anclaron su huella.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- jdbc: NamedParameterJdbcTemplate</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ findPage(FieldSheetsPage): FieldSheetsPageResult<br>+ findById(FieldSheetById): Optional&lt;FieldSheetResult&gt;<br>+ findRecordedScan(ScanIntegrityOfFieldSheet): Optional&lt;RecordedScanResult&gt;<br>+ findScanKey(ScanOfFieldSheet): Optional&lt;String&gt;</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">ObjectStoreConfiguration</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Configuration</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Crea el cliente S3 y el firmador de enlaces hacia el almacén de objetos.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Ninguno</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ scanStoreClient(): S3Client<br>+ scanStorePresigner(): S3Presigner</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">ObjectStoreScanStore</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Domain Service Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa ScanStore consultando los metadatos del objeto subido, y toma su huella leyendo sus bytes por partes a través de SHA-256, sin cargar el PDF entero en memoria.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- client: S3Client<br>- bucket: String</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ inspect(key): FieldSheetScan<br>+ fingerprint(key): ScanFingerprint</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">ObjectStoreScanLinkProjection</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Projection Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa ScanLinkProjection con enlaces firmados de subida y descarga válidos por 15 minutos.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- presigner: S3Presigner<br>- bucket: String</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ uploadLink(ScanUploadSlot): ScanLinkResult<br>+ downloadLink(key): ScanLinkResult</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">HttpTaskLedger</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Domain Service Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa TaskLedger contra la API de tareas de poi, autenticándose con un token de servicio.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- client: RestClient</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ registerDelivery(taskCode, fieldSheetId, executionDate): DeliveryOutcome<br>+ relink(taskCode, fromTaskCode, fieldSheetId): RelinkOutcome<br>+ complete(taskCode, fieldSheetId): void<br>+ reopen(taskCode, fieldSheetId): void</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">VisionModelFieldSheetReader</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Domain Service Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa FieldSheetReader con un modelo de visión a través de la API de chat completions de OpenAI: convierte las dos primeras páginas del PDF en imágenes y pide una respuesta que siga un esquema JSON.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- client: RestClient<br>- store: S3Client<br>- bucket: String<br>- model: String</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ read(key): ReadingOutcome</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JpaAnchorBatchRepositoryAdapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Repository Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa AnchorBatchRepository con JPA, traduciendo entre el agregado y su entidad.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- delegate: AnchorBatchJpaRepository<br>- publisher: ApplicationEventPublisher</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ save(batch): AnchorBatch<br>+ getById(id): AnchorBatch<br>+ findSent(): List&lt;AnchorBatch&gt;</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">AnchorBatchEntity</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JPA Entity</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Fila de la tabla anchor_batches con sus huellas.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">id, root, transactionHash, chainId<br>sentAt, status, blockNumber, minedAt<br>fingerprints: List&lt;AnchoredFingerprintRow&gt;</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Getters</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">AnchoredFingerprintRow</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JPA Embeddable</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Fila de la tabla anchor_batch_fingerprints.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">fieldSheetId: UUID<br>fingerprint: String</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Getters</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">AnchorBatchJpaRepository</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Spring Data Repository</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Acceso JPA a anchor_batches.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Ninguno</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ findByStatus(status): List&lt;AnchorBatchEntity&gt;</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">JdbcUnanchoredFingerprintProjection</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Projection Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa UnanchoredFingerprintProjection con una consulta SQL que busca las fichas con huella sin un lote enviado o confirmado que la ancle.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- jdbc: NamedParameterJdbcTemplate</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ findUnanchored(UnanchoredFingerprints): UnanchoredFingerprintsResult</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">MerkleFingerprintTree</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Domain Service Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa FingerprintTree con un árbol de Merkle SHA-256 construido como el de Certificate Transparency (RFC 6962).</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Ninguno</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ rootOf(fingerprints): FingerprintRoot</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">EthereumConfiguration</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Configuration</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Crea el cliente JSON-RPC del nodo de Ethereum y la cuenta de sgt a partir de su clave privada.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Ninguno</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ ethereumNode(rpcUrl): Web3j<br>+ ethereumAccount(privateKey): Credentials</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">EthereumBlockchain</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Domain Service Adapter</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">Implementa Blockchain con web3j sobre una cadena compatible con Ethereum.</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">- node: Web3j<br>- account: Credentials</td>
            <td style="border: 1px solid #333; padding: 6px 8px; vertical-align: top;">+ anchor(root): AnchorTransaction<br>+ progressOf(transaction): Optional&lt;AnchoringProgress&gt;<br>+ rootRecordedBy(transaction): Optional&lt;FingerprintRoot&gt;</td>
        </tr>
    </tbody>
</table>
</div>

HttpTaskLedger traduce las negativas de poi en respuestas del dominio (REFUSED) y cualquier otra falla en una InfrastructureException, de modo que el paso se reintenta. Las llamadas a poi usan un token obtenido de staff con el flujo client credentials, a través del componente compartido OAuth2ServiceTokens, y nunca reenvían el token de la persona que originó la solicitud.

<div style="width: 100%; overflow-x: auto;">
<table style="width: 100%; border-collapse: collapse; border: 1px solid #333; font-family: Arial, sans-serif; font-size: 14px; table-layout: fixed; overflow-wrap: anywhere; word-break: break-word;">
    <thead>
        <tr>
            <th style="border: 1px solid #333; padding: 8px 10px; text-align: left; width: 40%;">Operación de TaskLedger</th>
            <th style="border: 1px solid #333; padding: 8px 10px; text-align: left; width: 60%;">Llamada a poi</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">registerDelivery</td>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">POST /api/v1/tasks/{taskCode}/delivery</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">relink</td>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">POST /api/v1/tasks/{taskCode}/delivery/relink</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">complete</td>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">POST /api/v1/tasks/{taskCode}/completion</td>
        </tr>
        <tr>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">reopen</td>
            <td style="border: 1px solid #333; padding: 10px; vertical-align: top;">POST /api/v1/tasks/{taskCode}/reopening</td>
        </tr>
    </tbody>
</table>
</div>

VisionModelFieldSheetReader habla con el modelo de visión a través de la API de chat completions de OpenAI, la misma que responden Ollama y vLLM al servir un modelo localmente y los servicios que alojan los mismos modelos de pesos abiertos, por lo que el modelo que lee es configuración: una URL base, una clave y un nombre de modelo. Cada campo de la respuesta se valida por separado, y uno que no se sostiene, como un número de documento con el formato equivocado, se deja vacío en lugar de adivinarlo. Un PDF que no se puede leer o una respuesta que no es JSON cuentan como una lectura sin resultado; un modelo o un almacén que no responden cuentan como un intento fallido.

EthereumBlockchain ancla cada raíz con la transacción más simple que admite Ethereum: una transacción de la cuenta de sgt a sí misma, sin mover ether, cuyos datos son los 32 bytes de la raíz. No se despliega ningún contrato; la cadena guarda los datos con la transacción y cualquiera los lee a partir de su hash. La comisión sigue EIP-1559, con un límite de gas de 30000. Como toda cadena de Ethereum responde la misma API JSON-RPC, una cadena local de Anvil, la red de pruebas Sepolia y la red principal solo se distinguen por la URL del nodo y la clave privada de la cuenta.

MerkleFingerprintTree construye el árbol como lo hace Certificate Transparency (RFC 6962): una hoja es el SHA-256 de 0x00 seguido de la huella, un nodo interno es el SHA-256 de 0x01 seguido de sus dos hijos, y el último nodo de un nivel impar sube sin pareja. Cualquiera que tenga las huellas de un lote en orden reconstruye su raíz con estas reglas, sin depender de sgt.
