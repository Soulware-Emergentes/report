workspace "SGT" "Arquitectura de la solución SGT del programa de apoyo agrícola." {

    !identifiers hierarchical

    model {
        agente = person "Agente de campo" "Visita a los beneficiarios, levanta sus terrenos y envía las fichas de evaluación."
        asistente = person "Asistente de gerencia general" "Revisa y aprueba las fichas, y da seguimiento al avance del POI."
        planificador = person "Planificador" "Registra en POI los planes operativos aprobados por la gerencia."

        group "Programa de apoyo agrícola" {
            sgt = softwareSystem "SGT" "Registra los terrenos de los beneficiarios y el seguimiento de sus fichas de evaluación." {
                web = container "Aplicación web" "Revisión de fichas, consulta de terrenos y seguimiento de tareas." "" "Web Browser"
                movil = container "Aplicación móvil" "Registro de terrenos y envío de fichas desde el campo." "" "Mobile App"

                bff = container "BFF de SGT" "Inicia sesión con staff por la aplicación web, guarda en el servidor los tokens de cada persona y llama a las API con ellos. Sirve los archivos de la aplicación web." "Bun, Hono, openid-client" {
                    bffSession = component "Rutas de sesión" "/bff/login, /bff/callback, /bff/me y /bff/logout: inician y cierran la sesión con staff, y responden quién es la persona y cuánto le queda a su sesión." "Hono" "BFF"
                    bffProxy = component "Proxy de API" "Reenvía /api/sgt, /api/beneficiarios y /api/poi con el token de cada API, tras comprobar el token CSRF de los cambios." "Hono" "BFF"
                    bffSessions = component "Sessions" "Guarda en memoria la sesión de cada navegador: sus tokens, su ID token y las solicitudes de autorización pendientes." "TypeScript" "BFF"
                    bffStaff = component "Cliente de staff" "Arma las solicitudes de autorización con PKCE, canjea códigos, obtiene en silencio los tokens de Beneficiarios y de POI, y renueva tokens como cliente confidencial." "openid-client" "BFF"
                    bffStatic = component "Archivos de la aplicación web" "Sirve los archivos de la aplicación web, y su index.html para sus propias rutas." "Hono" "BFF"
                }

                api = container "API de SGT" "Lógica de negocio de terrenos, fichas y personas, como monolito modular." "Java 25, Spring Boot 4.1, Spring Modulith" {
                    serviceTokens = component "OAuth2ServiceTokens" "Obtiene de staff los tokens de servicio con el flujo client credentials." "Spring Security OAuth2 Client" "Shared"

                    fsController = component "FieldSheetController" "Recibe las solicitudes REST de fichas y exige el rol del llamador." "Spring MVC" "Monitoring"
                    fsEvents = component "Consumidores de eventos de fichas" "FieldSheetSubmittedHandler, FieldSheetApprovedHandler, FieldSheetRejectedHandler y FieldSheetReadingStartedHandler." "Spring Modulith" "Monitoring"
                    fsCommands = component "FieldSheetCommandService" "Ejecuta los comandos de fichas a través de sus handlers." "Spring" "Monitoring"
                    fsQueries = component "FieldSheetQueryService" "Responde las consultas de fichas y de sus PDF, y verifica la integridad de cada PDF y de su anclaje." "Spring" "Monitoring"
                    fsDomain = component "Modelo de dominio de fichas" "Agregados FieldSheet y AnchorBatch, sus objetos de valor y sus eventos." "Java" "Monitoring"
                    fsRepository = component "JpaFieldSheetRepositoryAdapter" "Persiste el agregado FieldSheet y publica sus eventos." "Spring Data JPA" "Monitoring"
                    fsProjection = component "JdbcFieldSheetProjection" "Lee las fichas con SQL, con su lectura y el lote que ancló su huella." "Spring JDBC" "Monitoring"
                    scanAdapters = component "ObjectStoreScanStore y ObjectStoreScanLinkProjection" "Verifican los PDF subidos, toman su huella SHA-256 y emiten enlaces firmados." "AWS SDK S3" "Monitoring"
                    taskLedger = component "HttpTaskLedger" "Registra en poi las entregas y revisiones de las tareas." "Spring RestClient" "Monitoring"
                    reader = component "VisionModelFieldSheetReader" "Lee los campos críticos del PDF con un modelo de visión." "Spring RestClient, PDFBox" "Monitoring"
                    anchorSchedule = component "AnchorBatchSchedule" "Ancla cada cierto tiempo las huellas pendientes y sigue los lotes enviados." "Spring Scheduling" "Monitoring"
                    anchorCommands = component "AnchorBatchCommandService" "Ancla lotes de huellas y registra el avance de sus transacciones." "Spring" "Monitoring"
                    anchorQueries = component "AnchorBatchQueryService" "Responde qué huellas faltan anclar." "Spring" "Monitoring"
                    anchorPersistence = component "JpaAnchorBatchRepositoryAdapter y JdbcUnanchoredFingerprintProjection" "Persisten los lotes anclados y leen las huellas pendientes." "Spring Data JPA, Spring JDBC" "Monitoring"
                    fingerprintTree = component "MerkleFingerprintTree" "Calcula la raíz del árbol de Merkle de un lote, como RFC 6962." "Java" "Monitoring"
                    blockchainClient = component "EthereumBlockchain" "Envía la raíz de cada lote en una transacción y lee su estado y sus datos." "web3j" "Monitoring"

                    plotController = component "PlotController" "Recibe las solicitudes REST de terrenos y exige el rol del llamador." "Spring MVC" "Plots"
                    plotCommands = component "PlotCommandService" "Registra terrenos a través de RegisterPlotHandler." "Spring" "Plots"
                    plotQueries = component "PlotQueryService" "Responde las consultas de terrenos." "Spring" "Plots"
                    plotDomain = component "Modelo de dominio de terrenos" "Agregado Plot y sus objetos de valor." "Java" "Plots"
                    plotRepository = component "JpaPlotRepositoryAdapter" "Persiste el agregado Plot y busca terrenos que se intersecan." "Spring Data JPA, Hibernate Spatial" "Plots"
                    plotProjection = component "JdbcPlotProjection" "Lee los terrenos con SQL, también los de una vista del mapa." "Spring JDBC" "Plots"
                    plotGeometry = component "JtsPlotGeometry" "Calcula el área compartida entre dos perímetros." "JTS" "Plots"
                    plotDistricts = component "JdbcPlotDistricts" "Obtiene el distrito que comparte más área con un perímetro." "Spring JDBC, PostGIS" "Plots"

                    peopleApi = component "PeopleApiService" "Resuelve identidades de personas en sus datos para los demás módulos." "Spring" "People"
                    peopleQueries = component "BeneficiaryQueryService y StaffQueryService" "Consultan beneficiarios y personal por lotes." "Spring" "People"
                    beneficiaryClient = component "HttpBeneficiaryProjection" "Consulta el registro de beneficiarios." "Spring RestClient" "People"
                    personClient = component "HttpPersonProjection" "Consulta el directorio de staff." "Spring RestClient" "People"
                }

                scans = container "Almacén de PDF" "Guarda los PDF escaneados de las fichas." "Almacenamiento de objetos compatible con S3" "Storage"
                db = container "Base de datos de SGT" "Terrenos, fichas y registro de publicación de eventos." "PostgreSQL, PostGIS" "Database"
            }

            poi = softwareSystem "POI" "Plan Operativo Institucional: planes, objetivos, actividades y tareas." {
                web = container "Aplicación web de POI" "Registro de los planes aprobados a partir de un libro de Excel, y consulta de los planes y su avance." "Angular" "Web Browser"
                bff = container "BFF de POI" "Inicia sesión con staff por la aplicación web de POI, guarda en el servidor los tokens de cada persona y llama a la API de POI con ellos. Sirve los archivos de la aplicación web." "Bun, Hono, openid-client"

                api = container "API de POI" "Planes y tareas, y el registro de sus entregas." "Java 25, Spring Boot 4.1, Spring Modulith" {
                    planController = component "PlanController" "Recibe las solicitudes REST de planes: los lista y registra uno entero, con sus objetivos y actividades." "Spring MVC" "Planning"
                    taskController = component "TaskController" "Recibe las solicitudes REST de tareas y de sus entregas." "Spring MVC" "Planning"
                    followUpController = component "BeneficiaryFollowUpController" "Recibe las solicitudes REST de seguimientos de beneficiarios: los define, y los lista y lee según quién llama." "Spring MVC" "Planning"
                    taskEvents = component "Consumidores de eventos de tareas" "TaskDefinedHandler y TaskCompletedHandler." "Spring Modulith" "Planning"
                    planCommands = component "PlanCommandService" "Registra planes enteros y lleva las tareas abiertas de cada actividad." "Spring" "Planning"
                    taskCommands = component "TaskCommandService" "Define tareas y registra, completa, reabre y reasigna sus entregas." "Spring" "Planning"
                    planQueries = component "PlanQueryService" "Responde las consultas de planes y su avance." "Spring" "Planning"
                    taskQueries = component "TaskQueryService" "Responde las consultas de tareas y de seguimientos de beneficiarios, por código o por páginas filtradas, según la persona responsable." "Spring" "Planning"
                    domain = component "Modelo de dominio de planificación" "Agregados Plan y Task y sus objetos de valor." "Java" "Planning"
                    repositories = component "JpaPlanRepositoryAdapter y JpaTaskRepositoryAdapter" "Persisten los agregados Plan y Task y publican sus eventos." "Spring Data JPA" "Planning"
                    projections = component "Proyecciones JDBC" "JdbcPlanProjection, JdbcTaskProjection, JdbcPendingTaskProjection y JdbcBeneficiaryFollowUpProjection." "Spring JDBC" "Planning"
                }
                db = container "Base de datos de POI" "Planes, objetivos, actividades y tareas." "PostgreSQL" "Database"
            }

            staff = softwareSystem "Staff" "Directorio del personal y proveedor de identidad de la organización." {
                api = container "API de Staff" "Directorio de personal y servidor de autorización OAuth 2.1 y OpenID Connect." "Java 25, Spring Boot 4.1, Spring Authorization Server" {
                    personController = component "PersonController" "Expone las consultas del directorio a otros servicios." "Spring MVC" "Directory"
                    directoryApi = component "DirectoryApiService" "Autentica credenciales, resuelve personas y lista los grupos de una persona." "Spring" "Directory"
                    directoryQueries = component "AccountQueryService, PersonQueryService y GroupQueryService" "Responden las consultas del directorio." "Spring" "Directory"
                    directoryProjections = component "Proyecciones JDBC del directorio" "JdbcCredentialProjection, JdbcPersonProjection y JdbcGroupMembershipProjection." "Spring JDBC" "Directory"

                    authServer = component "Servidor de autorización" "Endpoints OAuth 2.1 y OpenID Connect, incluidos el inicio de sesión silencioso con prompt=none, los refresh tokens y el cierre de sesión iniciado por la aplicación." "Spring Authorization Server" "IdentityProvider"
                    staffPages = component "Páginas de staff" "Formulario de inicio de sesión, aviso de regreso a la aplicación, hub de aplicaciones y confirmación del cierre de sesión, en inglés y español." "Spring MVC, Thymeleaf" "IdentityProvider"
                    unhintedLogout = component "UnhintedLogout y PostLogoutRedirect" "Aceptan el cierre de sesión que una aplicación pide sin ID token, que la persona confirma, y validan a dónde vuelve." "Spring Authorization Server, Spring Security" "IdentityProvider"
                    loginProvider = component "DirectoryAuthenticationProvider" "Verifica las credenciales del formulario contra el directorio." "Spring Security" "IdentityProvider"
                    eligibility = component "EligibilityValidator" "Admite a una persona solo si sus grupos tienen un rol en la API solicitada." "Spring Authorization Server" "IdentityProvider"
                    tokenCustomizer = component "StaffTokenCustomizer" "Agrega roles, scopes y perfil a los tokens." "Spring Authorization Server" "IdentityProvider"
                    clientRepository = component "ProjectedRegisteredClientRepository" "Entrega las aplicaciones registradas al servidor de autorización: cómo se autentican según su tipo, y sus flujos, con refresh tokens de duración fija para las que inician sesión de personas y guardan un secreto." "Spring Authorization Server" "IdentityProvider"
                    grantProjections = component "JdbcClientProjection y JdbcGrantProjection" "Leen aplicaciones registradas, sus flujos, sistemas y entornos, roles y scopes." "Spring JDBC" "IdentityProvider"
                }
                db = container "Base de datos de Staff" "Personas, grupos, API y aplicaciones registradas." "PostgreSQL" "Database"
            }

            beneficiarios = softwareSystem "Beneficiarios" "Registro institucional de los beneficiarios del programa." {
                api = container "API de Beneficiarios" "Consulta de beneficiarios por documento legal, de solo lectura." "Java 25, Spring Boot 4.1, Spring Modulith" {
                    controller = component "BeneficiaryController" "Expone la página a otros servicios, y la búsqueda por documentos también al agente de campo." "Spring MVC" "Registry"
                    queries = component "BeneficiaryQueryService" "Valida los criterios y responde las consultas del registro." "Spring" "Registry"
                    projection = component "JdbcBeneficiaryProjection" "Lee los beneficiarios con SQL." "Spring JDBC" "Registry"
                    seeder = component "BeneficiarySeeder" "Carga los beneficiarios de prueba en un registro vacío al iniciar." "Spring Boot" "Registry"
                }
                db = container "Base de datos de Beneficiarios" "Datos personales de los beneficiarios." "PostgreSQL" "Database"
            }

            ia = softwareSystem "Modelo de visión" "Modelo de lenguaje con visión, de pesos abiertos, que lee los campos críticos de la ficha escaneada para su revisión. Se sirve con una API compatible con la de OpenAI."

            fileServer = softwareSystem "File Server" "Almacenamiento de archivos físicos de la institución." "Storage"
            dbInstitucional = softwareSystem "Base de Datos Institucional" "Motor de base de datos físico compartido, con esquemas lógicos aislados por servicio." "Database"
        }

        ethereum = softwareSystem "Red Ethereum" "Cadena de bloques pública en la que sgt ancla las huellas de los PDF de las fichas."

        # Personas
        agente -> sgt.movil "Registra terrenos y envía fichas con"
        asistente -> sgt.web "Revisa fichas y consulta tareas con"
        agente -> sgt.web "Registra terrenos sobre el mapa, consulta sus visitas de seguimiento y envía fichas con"
        agente -> staff.api.staffPages "Inicia sesión y abre sus aplicaciones en" "HTTPS"
        asistente -> staff.api.staffPages "Inicia sesión y abre sus aplicaciones en" "HTTPS"
        planificador -> poi.web "Registra planes y consulta su avance con"
        asistente -> poi.web "Consulta los planes y su avance con"
        planificador -> staff.api.staffPages "Inicia sesión y abre sus aplicaciones en" "HTTPS"

        # Contenedores de SGT
        sgt.movil -> sgt.api.fsController "Envía fichas" "JSON/HTTPS"
        sgt.movil -> sgt.api.plotController "Registra y consulta terrenos" "JSON/HTTPS"
        sgt.movil -> sgt.scans "Sube el PDF con un enlace firmado" "HTTPS"
        sgt.web -> sgt.bff.bffStatic "Descarga sus archivos de" "HTTPS"
        sgt.web -> sgt.bff.bffSession "Inicia y cierra sesión, y consulta quién es la persona con" "HTTPS, cookie de sesión"
        sgt.web -> sgt.bff.bffProxy "Llama a las API con" "JSON/HTTPS, cookie de sesión"
        sgt.web -> sgt.scans "Sube y descarga el PDF con un enlace firmado" "HTTPS"
        sgt.movil -> staff.api.authServer "Obtiene el token de la persona" "OpenID Connect, PKCE"

        # BFF de SGT
        sgt.bff.bffSession -> sgt.bff.bffStaff "Inicia sesión y obtiene los tokens de la persona con"
        sgt.bff.bffSession -> sgt.bff.bffSessions "Abre, lee y cierra sesiones en"
        sgt.bff.bffProxy -> sgt.bff.bffSessions "Lee los tokens de la persona de"
        sgt.bff.bffProxy -> sgt.bff.bffStaff "Renueva el token por vencer con"
        sgt.bff.bffStaff -> staff.api.authServer "Inicia sesión de la persona, canjea códigos y renueva tokens" "OpenID Connect, PKCE, refresh token"
        sgt.bff.bffProxy -> sgt.api.fsController "Lista, revisa y reasigna fichas" "JSON/HTTPS"
        sgt.bff.bffProxy -> sgt.api.plotController "Consulta los terrenos del mapa y registra terrenos" "JSON/HTTPS"
        sgt.bff.bffProxy -> beneficiarios.api.controller "Busca al beneficiario por documento" "JSON/HTTPS"
        sgt.bff.bffProxy -> poi.api.followUpController "Lista y lee los seguimientos de la persona como miembro" "JSON/HTTPS"
        sgt.bff.bffProxy -> poi.api.taskController "Consulta y define tareas" "JSON/HTTPS" "Planificado"

        # Monitoring
        sgt.api.fsController -> sgt.api.fsCommands "Envía comandos a"
        sgt.api.fsController -> sgt.api.fsQueries "Consulta"
        sgt.api.fsEvents -> sgt.api.fsCommands "Envía comandos a"
        sgt.api.fsCommands -> sgt.api.fsDomain "Ejecuta las reglas de"
        sgt.api.fsCommands -> sgt.api.fsRepository "Carga y guarda fichas con"
        sgt.api.fsCommands -> sgt.api.scanAdapters "Verifica el PDF subido y toma su huella con"
        sgt.api.fsCommands -> sgt.api.taskLedger "Informa entregas y revisiones con"
        sgt.api.fsQueries -> sgt.api.fsProjection "Lee fichas con"
        sgt.api.fsQueries -> sgt.api.scanAdapters "Obtiene enlaces firmados y la huella actual del PDF de"
        sgt.api.fsRepository -> sgt.api.fsEvents "Publica los eventos del agregado para" "Spring Modulith"
        sgt.api.fsRepository -> sgt.db "Lee y escribe" "JPA/JDBC"
        sgt.api.fsProjection -> sgt.db "Lee" "JDBC"
        sgt.api.scanAdapters -> sgt.scans "Consulta y firma enlaces" "S3 API"
        sgt.api.taskLedger -> sgt.api.serviceTokens "Obtiene su token de"
        sgt.api.taskLedger -> poi.api.taskController "Registra entregas, completa, reabre y reasigna tareas" "JSON/HTTPS"
        sgt.api.fsCommands -> sgt.api.reader "Lee el PDF con"
        sgt.api.reader -> sgt.scans "Descarga el PDF" "S3 API"
        sgt.api.reader -> ia "Envía las primeras páginas del PDF y recibe sus campos" "JSON/HTTPS, chat completions de OpenAI"
        sgt.api.fsQueries -> sgt.api.fingerprintTree "Reconstruye la raíz del lote con"
        sgt.api.fsQueries -> sgt.api.blockchainClient "Lee la raíz registrada en la cadena con"
        sgt.api.anchorSchedule -> sgt.api.anchorQueries "Consulta las huellas pendientes en"
        sgt.api.anchorSchedule -> sgt.api.anchorCommands "Envía comandos a"
        sgt.api.anchorCommands -> sgt.api.fsDomain "Ejecuta las reglas de"
        sgt.api.anchorCommands -> sgt.api.anchorPersistence "Carga y guarda lotes con"
        sgt.api.anchorCommands -> sgt.api.fingerprintTree "Calcula la raíz del lote con"
        sgt.api.anchorCommands -> sgt.api.blockchainClient "Envía la raíz y consulta su transacción con"
        sgt.api.anchorQueries -> sgt.api.anchorPersistence "Lee las huellas pendientes con"
        sgt.api.anchorPersistence -> sgt.db "Lee y escribe" "JPA/JDBC"
        sgt.api.blockchainClient -> ethereum "Envía transacciones y lee su estado y sus datos" "JSON-RPC/HTTPS"

        # Plots
        sgt.api.plotController -> sgt.api.plotCommands "Envía comandos a"
        sgt.api.plotController -> sgt.api.plotQueries "Consulta"
        sgt.api.plotCommands -> sgt.api.plotDomain "Ejecuta las reglas de"
        sgt.api.plotCommands -> sgt.api.plotRepository "Carga vecinos y guarda terrenos con"
        sgt.api.plotCommands -> sgt.api.plotGeometry "Mide superposiciones con"
        sgt.api.plotCommands -> sgt.api.plotDistricts "Obtiene el distrito del terreno con"
        sgt.api.plotDistricts -> sgt.db "Lee los límites distritales" "JDBC, PostGIS"
        sgt.api.plotQueries -> sgt.api.plotProjection "Lee terrenos con"
        sgt.api.plotRepository -> sgt.db "Lee y escribe" "JPA, PostGIS"
        sgt.api.plotProjection -> sgt.db "Lee" "JDBC, PostGIS"

        # People
        sgt.api.peopleApi -> sgt.api.peopleQueries "Consulta"
        sgt.api.peopleQueries -> sgt.api.beneficiaryClient "Busca beneficiarios con"
        sgt.api.peopleQueries -> sgt.api.personClient "Busca personal con"
        sgt.api.beneficiaryClient -> sgt.api.serviceTokens "Obtiene su token de"
        sgt.api.personClient -> sgt.api.serviceTokens "Obtiene su token de"
        sgt.api.beneficiaryClient -> beneficiarios.api.controller "Busca beneficiarios por documento" "JSON/HTTPS"
        sgt.api.personClient -> staff.api.personController "Busca personas por identidad" "JSON/HTTPS"
        sgt.api.serviceTokens -> staff.api.authServer "Obtiene tokens de servicio" "OAuth 2.1 client credentials"

        # POI web
        poi.web -> poi.bff "Inicia y cierra sesión, y llama a la API de POI con" "JSON/HTTPS, cookie de sesión"
        poi.bff -> staff.api.authServer "Inicia sesión de la persona, canjea códigos y renueva tokens" "OpenID Connect, PKCE, refresh token"
        poi.bff -> poi.api.planController "Lista y registra planes" "JSON/HTTPS"

        # Planning
        poi.api.planController -> poi.api.planCommands "Envía comandos a"
        poi.api.planController -> poi.api.planQueries "Consulta"
        poi.api.taskController -> poi.api.taskCommands "Envía comandos a"
        poi.api.taskController -> poi.api.taskQueries "Consulta"
        poi.api.followUpController -> poi.api.taskCommands "Envía comandos a"
        poi.api.followUpController -> poi.api.taskQueries "Consulta"
        poi.api.followUpController -> poi.api.planQueries "Consulta"
        poi.api.planCommands -> poi.api.domain "Ejecuta las reglas de"
        poi.api.taskCommands -> poi.api.domain "Ejecuta las reglas de"
        poi.api.planCommands -> poi.api.repositories "Carga y guarda planes con"
        poi.api.taskCommands -> poi.api.repositories "Carga y guarda tareas con"
        poi.api.planQueries -> poi.api.projections "Lee planes con"
        poi.api.taskQueries -> poi.api.projections "Lee tareas con"
        poi.api.repositories -> poi.db "Lee y escribe" "JPA/JDBC"
        poi.api.repositories -> poi.api.taskEvents "Publica los eventos de las tareas para" "Spring Modulith"
        poi.api.taskEvents -> poi.api.planCommands "Envía comandos a"
        poi.api.projections -> poi.db "Lee" "JDBC"
        poi.api -> staff.api.authServer "Valida tokens con la clave publicada por" "JWKS"

        # Directory
        staff.api.personController -> staff.api.directoryQueries "Consulta"
        staff.api.directoryApi -> staff.api.directoryQueries "Consulta"
        staff.api.directoryQueries -> staff.api.directoryProjections "Lee con"
        staff.api.directoryProjections -> staff.db "Lee" "JDBC"

        # Identity Provider
        staff.api.authServer -> staff.api.staffPages "Envía al navegador sin sesión al formulario de"
        staff.api.staffPages -> staff.api.loginProvider "Autentica el formulario con"
        staff.api.staffPages -> staff.api.grantProjections "Lee la aplicación que pide el inicio de sesión y las que la persona puede abrir de"
        staff.api.staffPages -> staff.api.directoryApi "Lee el perfil y los grupos de la persona con"
        staff.api.authServer -> staff.api.eligibility "Valida el acceso con"
        staff.api.authServer -> staff.api.tokenCustomizer "Arma los tokens con"
        staff.api.authServer -> staff.api.clientRepository "Busca aplicaciones registradas en"
        staff.api.authServer -> staff.api.unhintedLogout "Atiende el cierre de sesión sin ID token con"
        staff.api.unhintedLogout -> staff.api.staffPages "Pide a la persona que confirme el cierre de sesión en"
        staff.api.unhintedLogout -> staff.api.clientRepository "Valida la aplicación y su URI de vuelta con"
        staff.api.loginProvider -> staff.api.directoryApi "Verifica credenciales con"
        staff.api.eligibility -> staff.api.directoryApi "Lista los grupos de la persona con"
        staff.api.eligibility -> staff.api.grantProjections "Lee roles de"
        staff.api.tokenCustomizer -> staff.api.directoryApi "Lee perfil y grupos con"
        staff.api.tokenCustomizer -> staff.api.grantProjections "Lee roles y scopes de"
        staff.api.clientRepository -> staff.api.grantProjections "Lee aplicaciones de"
        staff.api.grantProjections -> staff.db "Lee" "JDBC"

        # Beneficiarios
        beneficiarios.api.controller -> beneficiarios.api.queries "Consulta"
        beneficiarios.api.queries -> beneficiarios.api.projection "Lee beneficiarios con"
        beneficiarios.api.projection -> beneficiarios.db "Lee" "JDBC"
        beneficiarios.api.seeder -> beneficiarios.db "Carga los beneficiarios de prueba en" "JDBC"
        beneficiarios.api -> staff.api.authServer "Valida tokens con la clave publicada por" "JWKS"
        sgt.api -> staff.api.authServer "Valida tokens con la clave publicada por" "JWKS"

        # Infraestructura institucional
        sgt -> fileServer "Guarda los PDF escaneados de las fichas en" "S3 API"
        sgt -> dbInstitucional "Lee y escribe terrenos y fichas en su esquema de" "JDBC"
        poi -> dbInstitucional "Lee y escribe planes y tareas en su esquema de" "JDBC"
        staff -> dbInstitucional "Lee personas y aplicaciones en su esquema de" "JDBC"
        beneficiarios -> dbInstitucional "Lee beneficiarios en su esquema de" "JDBC"

        prod = deploymentEnvironment "Producción" {
            onprem = deploymentNode "Infraestructura on-premise" "Servidores de la institución; los datos de beneficiarios no salen de ella." "Centro de datos institucional" {
                app = deploymentNode "Servidor de aplicaciones" "Ejecuta las API de la solución." "Linux" {
                    proxy = infrastructureNode "Nginx" "Proxy inverso y balanceador de carga hacia las instancias de cada API." "Nginx"
                    sgtJvm = deploymentNode "JVM de SGT" "Instancias de la API de SGT, cada una con su Tomcat embebido." "Java 25" "" 3 {
                        sgtApi = containerInstance sgt.api
                    }
                    poiJvm = deploymentNode "JVM de POI" "Instancia de la API de POI." "Java 25" {
                        poiApi = containerInstance poi.api
                    }
                    staffJvm = deploymentNode "JVM de Staff" "Instancia de la API de Staff." "Java 25" {
                        staffApi = containerInstance staff.api
                    }
                    beneficiariosJvm = deploymentNode "JVM de Beneficiarios" "Instancia de la API de Beneficiarios." "Java 25" {
                        beneficiariosApi = containerInstance beneficiarios.api
                    }
                }
                data = deploymentNode "Servidor de base de datos" "Aloja las bases de datos de cada servicio." "Linux" {
                    pooler = infrastructureNode "PgBouncer" "Agrupa las conexiones de las instancias en modo transacción." "PgBouncer"
                    postgres = deploymentNode "PostgreSQL" "Una base de datos por servicio, con roles separados para migraciones y ejecución." "PostgreSQL" {
                        sgtDb = containerInstance sgt.db
                        poiDb = containerInstance poi.db
                        staffDb = containerInstance staff.db
                        beneficiariosDb = containerInstance beneficiarios.db
                    }
                }
                files = deploymentNode "Servidor de archivos" "Guarda los PDF de las fichas." "Linux" {
                    objectStore = deploymentNode "Almacenamiento de objetos" "Bucket de PDF accesible con enlaces firmados." "Compatible con S3" {
                        scans = containerInstance sgt.scans
                    }
                }
                model = deploymentNode "Servidor del modelo de visión" "Sirve el modelo de visión dentro de la institución, de modo que los PDF de las fichas no salen de ella." "Linux, GPU" {
                    modelServer = deploymentNode "vLLM" "Servidor de inferencia con una API compatible con la de OpenAI." "vLLM" {
                        visionModel = softwareSystemInstance ia
                    }
                }
                web = deploymentNode "Servidor web" "Sirve las aplicaciones web y sus BFF." "Linux" {
                    bffProcess = deploymentNode "Proceso del BFF" "Una instancia, con las sesiones en memoria; entrega los archivos de la aplicación web al navegador." "Bun 1.4" {
                        bff = containerInstance sgt.bff
                    }
                    poiBffProcess = deploymentNode "Proceso del BFF de POI" "Una instancia, con las sesiones en memoria; entrega los archivos de la aplicación web de POI al navegador." "Bun 1.4" {
                        poiBff = containerInstance poi.bff
                    }
                }
            }
            browser = deploymentNode "Navegador" "Navegador con el que el asistente, el agente o el planificador usan las aplicaciones web." "Navegador web" {
                webApp = containerInstance sgt.web
                poiWebApp = containerInstance poi.web
            }
            device = deploymentNode "Dispositivo del agente de campo" "Teléfono con el que el agente trabaja en campo." "Android" {
                mobileApp = containerInstance sgt.movil
            }

            prod.onprem.app.proxy -> prod.onprem.app.sgtJvm.sgtApi "Reenvía las solicitudes a" "HTTP"
            prod.onprem.app.proxy -> prod.onprem.app.poiJvm.poiApi "Reenvía las solicitudes a" "HTTP"
            prod.onprem.app.proxy -> prod.onprem.app.staffJvm.staffApi "Reenvía las solicitudes a" "HTTP"
            prod.onprem.app.proxy -> prod.onprem.app.beneficiariosJvm.beneficiariosApi "Reenvía las solicitudes a" "HTTP"
            prod.onprem.app.sgtJvm.sgtApi -> prod.onprem.data.pooler "Abre conexiones a través de" "JDBC"
            prod.onprem.app.poiJvm.poiApi -> prod.onprem.data.pooler "Abre conexiones a través de" "JDBC"
            prod.onprem.app.staffJvm.staffApi -> prod.onprem.data.pooler "Abre conexiones a través de" "JDBC"
            prod.onprem.data.pooler -> prod.onprem.data.postgres "Multiplexa conexiones hacia" "PostgreSQL"
            prod.device.mobileApp -> prod.onprem.app.proxy "Llama a las API a través de" "HTTPS"
            prod.onprem.web.bffProcess.bff -> prod.onprem.app.proxy "Llama a las API y a staff a través de" "HTTPS"
            prod.onprem.web.poiBffProcess.poiBff -> prod.onprem.app.proxy "Llama a la API de POI y a staff a través de" "HTTPS"
        }
    }

    views {
        systemLandscape "Landscape" "Panorama de los sistemas de la institución y sus usuarios." {
            include *
        }

        systemContext sgt "Contexto" "SGT, sus usuarios y los sistemas con los que se comunica." {
            include *
        }

        container sgt "Contenedores" "Contenedores de SGT y los sistemas que usan." {
            include *
        }

        container poi "Contenedores-POI" "Contenedores de POI y los sistemas que usan." {
            include *
            autoLayout lr
        }

        component sgt.bff "Componentes-BFF" "Componentes del BFF de la aplicación web de SGT." {
            include "element.tag==BFF"
            include sgt.web sgt.api beneficiarios.api poi.api staff.api
        }

        component sgt.api "Componentes-Monitoring" "Componentes del módulo Monitoring de la API de SGT." {
            include "element.tag==Monitoring"
            include sgt.api.serviceTokens sgt.bff sgt.movil sgt.db sgt.scans poi.api ia ethereum
            autoLayout lr 300 150
        }

        component sgt.api "Componentes-Plots" "Componentes del módulo Plots de la API de SGT." {
            include "element.tag==Plots"
            include sgt.movil sgt.bff sgt.db
        }

        component sgt.api "Componentes-People" "Componentes del módulo People de la API de SGT." {
            include "element.tag==People"
            include sgt.api.serviceTokens beneficiarios.api staff.api
        }

        component poi.api "Componentes-Planning" "Componentes del contexto Planning de la API de POI." {
            include "element.tag==Planning"
            include sgt.bff sgt.api poi.bff poi.db
        }

        component staff.api "Componentes-Directory" "Componentes del módulo Directory de la API de Staff." {
            include "element.tag==Directory"
            include sgt.api staff.api.loginProvider staff.api.eligibility staff.api.tokenCustomizer staff.api.staffPages staff.db
        }

        component staff.api "Componentes-IdentityProvider" "Componentes del módulo Identity Provider de la API de Staff." {
            include "element.tag==IdentityProvider"
            include sgt.bff sgt.movil sgt.api poi.bff poi.api beneficiarios.api staff.api.directoryApi staff.db
            autoLayout lr 300 150
        }

        component beneficiarios.api "Componentes-Beneficiarios" "Componentes del módulo Registry de la API de Beneficiarios." {
            include "element.tag==Registry"
            include sgt.api sgt.bff beneficiarios.db staff.api
        }

        deployment * "Producción" "Despliegue" "Despliegue on-premise de la solución." {
            include *
            autoLayout lr
        }

        styles {
            element "Element" {
                background #ffffff
                color #1f2937
                stroke #1f2937
            }
            element "Person" {
                shape Person
                background #1d4ed8
                color #ffffff
            }
            element "Software System" {
                background #2563eb
                color #ffffff
            }
            element "Container" {
                background #60a5fa
                color #0f172a
            }
            element "Component" {
                background #dbeafe
                color #0f172a
            }
            element "Database" {
                shape Cylinder
            }
            element "Storage" {
                shape Folder
            }
            element "Web Browser" {
                shape WebBrowser
            }
            element "Mobile App" {
                shape MobileDevicePortrait
            }
            element "Planificado" {
                border Dashed
                opacity 60
            }
            relationship "Planificado" {
                dashed true
                opacity 60
            }
        }
    }
}
