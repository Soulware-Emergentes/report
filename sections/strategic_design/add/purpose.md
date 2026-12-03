El programa de apoyo agrícola opera hoy con procesos manuales, sistemas aislados entre sí y un apego al papel como fuente de verdad. El propósito de este diseño es definir una arquitectura para SGT que reduzca esa carga con mejoras puntuales sobre el flujo existente, cada una respaldada por una User Story del Product Backlog.

Las mejoras por segmento objetivo son las siguientes.

**Agente de campo georreferenciador**
- Detecta y corrige los errores de medición durante la misma visita.
- Cuenta con un respaldo verificable de su trabajo.

**Funcionario administrativo**
- Ubica con rapidez las fichas y tareas que requieren atención.
- Verifica los datos extraídos en lugar de transcribir cada ficha.
- Toma decisiones con la certeza de la integridad de los documentos.
- Dispone de los datos necesarios para tomar decisiones en un solo lugar.
- Obtiene el avance del POI y del PEI sin elaborar el reporte manualmente cada quincena.

**Tecnologías emergentes**

La propuesta se apoya en dos tecnologías emergentes, cada una al servicio de una de las mejoras anteriores:
- Blockchain: SGT calcula una huella criptográfica del PDF de cada ficha de campo, resume las huellas de un lote en una sola raíz y la registra en una transacción de la red pública Ethereum. Como esa transacción no puede alterarse ni borrarse, cualquiera puede comprobar después que el documento que guarda el sistema es el mismo que se entregó, sin depender de la confianza en quien administra la base de datos. Es la base de la certeza sobre la integridad de los documentos.
- Inteligencia artificial: un modelo de visión lee el escaneo de cada ficha entregada y extrae el documento del beneficiario, las fechas de evaluación y aseguramiento y los insumos utilizados. El funcionario administrativo pasa de transcribir cada ficha a verificar lo que el modelo extrajo, y el sistema reintenta la lectura cuando esta falla.

**Uso propuesto de n8n**

n8n es una plataforma de automatización de flujos de trabajo que conecta servicios mediante webhooks, tareas programadas y llamadas a APIs, configurados de forma visual. SGT se desarrolló sin n8n, pero su uso encaja en los bordes del sistema: en los procesos de notificación, monitoreo y recepción de documentos que dependen de herramientas externas como el correo, la mensajería o el almacenamiento compartido. Las reglas del negocio permanecen en los servicios, y n8n solo consume los eventos y las APIs que estos ya exponen, autenticado ante Staff como un cliente de servicio.

Los procesos en los que se usaría son los siguientes:
- Aviso al agente de campo cuando su ficha cambia de estado: SGT invoca un webhook al aprobar o rechazar una ficha, y n8n envía al agente un correo o un mensaje con el código de la ficha y el motivo, sin que deba ingresar a la aplicación para enterarse.
- Alertas sobre el anclaje y la lectura: n8n consulta periódicamente los lotes de anclaje fallidos, las fichas cuya lectura falló tras sus reintentos y el saldo de la billetera que paga las transacciones, y avisa al responsable técnico antes de que se acumulen fichas sin anclar o sin leer.
- Recepción de los planes aprobados: n8n vigila la carpeta compartida donde la gerencia deja los libros Excel de los planes aprobados, valida su formato y avisa al planificador para que los registre en POI.

La justificación es que estos procesos cambian con más frecuencia que el dominio y dependen de herramientas ajenas a la institución. Construirlos dentro de los servicios acoplaría el dominio a esas herramientas y exigiría código nuevo por cada canal o integración. Con n8n se configuran y se ajustan sin modificar el backend, y los servicios siguen siendo la única fuente de verdad.
