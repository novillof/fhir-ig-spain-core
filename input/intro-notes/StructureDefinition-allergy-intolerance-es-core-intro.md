Este perfil deriva de [AllergyIntolerance (EU core)](https://hl7.eu/fhir/base/2.0.1/StructureDefinition-allergyIntolerance-eu-core.html) y referencia a [PatientEsCore](StructureDefinition-patient-es-core.html). El elemento `code` es obligatorio por herencia y su conjunto de valores preferido es IPS. Puede expresar una sustancia o producto, un trastorno alérgico o de intolerancia, o una declaración sobre la ausencia o el desconocimiento de alergias. Una lista vacía por sí sola no indica que se haya confirmado la ausencia de alergias. [FHIR R4](https://hl7.org/fhir/R4/allergyintolerance.html) · [Conjunto de valores de IPS](https://www.hl7.org/fhir/uv/ips/2.0.1/en/ValueSet-allergies-intolerances-uv-ips.html).

### Codificación en el SNS

El texto consolidado del Real Decreto 1093/2010 especifica SNOMED CT para el agente causal en la Historia Clínica Resumida, y SNOMED CT o CIE para la manifestación clínica. Para el tipo de reacción, la gravedad, la criticidad y la certeza, el decreto identifica conjuntos eHDSI. La correspondencia con FHIR requiere tener en cuenta el significado de los códigos de origen. [Real Decreto 1093/2010, anexo X](https://www.boe.es/buscar/act.php?id=BOE-A-2010-14199#anx).

| Dato | Representación en FHIR R4 |
| --- | --- |
| Agente causal | `code` para el agente asociado al riesgo. `reaction.substance` permite especificar la sustancia o producto de un episodio concreto, dentro del alcance de `code`. |
| Manifestación clínica | `reaction.manifestation` para los signos o síntomas de la reacción. |
| Tipo de reacción | `type` cuando se conoce y el dato de origen distingue alergia de intolerancia. |
| Gravedad | `reaction.severity` para la gravedad del episodio. |
| Criticidad | `criticality` para el riesgo de daño en una exposición futura. |
| Certeza | `verificationStatus` para el estado de verificación de la alergia o intolerancia. |
| Estado y fechas | `clinicalStatus` para el estado clínico, `onset[x]` para el inicio y la extensión europea `allergyintolerance-abatement` para la fecha de resolución, cuando se conozca. |

La edición española de SNOMED CT ofrece conjuntos de referencia diferenciados para agente causal (OID `2.16.724.4.21.5.8.61`), trastornos alérgicos (`2.16.724.4.21.5.8.3`), intolerancias (`2.16.724.4.21.5.8.48.7`) y manifestaciones (`2.16.724.4.21.5.8.38`). Estos conjuntos sirven como referencia para selección y mapeo. Para intercambiar un concepto SNOMED CT, se usa `http://snomed.info/sct` en `Coding.system`, el identificador del concepto en `Coding.code` y, cuando se informa, la URI de la edición y versión en `Coding.version`. [Catálogo de OID del Ministerio de Sanidad](https://www.sanidad.gob.es/areas/saludDigital/interoperabilidadSemantica/modelClinico/CatalogoOIDs.htm) · [SNOMED CT en FHIR R4](https://hl7.org/fhir/R4/snomedct.html).

Para alergias a medicamentos, el principio activo o el excipiente identificado puede codificarse como agente. Cuando el dato de origen identifica un producto concreto, se puede representar ese producto con la precisión disponible. El Nomenclátor de la AEMPS es una fuente de datos de medicamentos y distingue el principio activo de distintos niveles de producto. [Documentación técnica del Nomenclátor](https://listadomedicamentos.aemps.gob.es/Desc_Tecnica_Nomenclator.pdf).

IB-Salut documentó el uso de `AllergyIntolerance` con un catálogo corporativo basado en SNOMED CT que incluye descripciones clínicas de sustancia activa (DCSA) del Nomenclátor para combinaciones de sustancias y vacunas. Es una experiencia autonómica que puede orientar el consenso sobre cómo intercambiar esos casos. [Comunicación de IB-Salut en Inforsalud 2025](https://seis.es/wp-content/uploads/2025/03/Libro-de-comunicaciones-Inforsalud-2025.pdf#page=123).

### Referencias de implementación

ÚNICAS vincula `code` a un conjunto extensible centrado en agentes causales en su guía FHIR R5. Spain Core adopta la semántica más amplia de `code` de EU Core R4, que permite conservar información ya registrada como trastorno y representar declaraciones de ausencia. El ejemplo de alergia al látex muestra el patrón de codificar por separado el agente y la manifestación. [Perfil ÚNICAS](https://unicas-fhir.sanidad.gob.es/StructureDefinition-UNICASAllergyIntolerance.html) · [Conjunto de agente causal de ÚNICAS](https://unicas-fhir.sanidad.gob.es/ValueSet-AgenteCausal.html) · [Ejemplo de alergia al látex](AllergyIntolerance-alergia-latex.html).
