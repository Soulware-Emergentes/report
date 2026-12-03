La capa de dominio de Monitoring se presenta en dos diagramas de clases UML, uno por agregado, junto con las identidades que toman del lenguaje publicado de People y del propio módulo. Se elaboraron en LucidChart.

El primer diagrama muestra el agregado FieldSheet.

<img src="assets/tactical_design/monitoring/code_level/class_diagram/domain.png" alt="Diagrama de clases del agregado FieldSheet" style="display: block; width: 100%; height: auto; margin: 0 auto;">

FieldSheet compone todos sus objetos de valor: la identidad, el código de ficha, el código de tarea, el estado, el PDF escaneado, su huella, el avance de la lectura automática y los insumos confirmados. Las fechas aparecen como atributos tipados con sus objetos de valor, sin clase propia en el diagrama. FieldSheetCode compone el año de envío en el que se numera. La huella tiene multiplicidad 0..1 porque las fichas enviadas antes de que se tomaran huellas no la tienen. ReadingProgress es una interfaz sellada con una clase por etapa, y solo la etapa Done guarda lo que se leyó. Las personas se referencian por identidad, con multiplicidad 0..1 para el beneficiario y el revisor, porque solo se conocen tras la revisión. Las interfaces TaskLedger, ScanStore y FieldSheetReader expresan lo que el dominio necesita de poi, del almacén de objetos y del modelo de visión sin depender de su implementación.

El segundo diagrama muestra el agregado AnchorBatch.

<img src="assets/tactical_design/monitoring/code_level/class_diagram/domain-anchor.png" alt="Diagrama de clases del agregado AnchorBatch" style="display: block; width: 100%; height: auto; margin: 0 auto;">

AnchorBatch compone las huellas que ancla, en el orden en que se calculó su raíz, la raíz, la transacción que la registró en la cadena de bloques y el avance de esa transacción. Cada huella anclada referencia a su ficha por identidad, porque la ficha pertenece al agregado FieldSheet. AnchoringProgress es una interfaz sellada con una clase por etapa, y solo la etapa Confirmed guarda el bloque y el momento en que se minó la transacción. Las interfaces FingerprintTree y Blockchain expresan el cálculo de la raíz y la cadena de bloques sin depender de su implementación.
