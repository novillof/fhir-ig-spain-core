Este perfil deriva de [Practitioner (EU core)](https://hl7.eu/fhir/base/2.0.1/StructureDefinition-practitioner-eu-core.html) y representa a la persona que ejerce una actividad sanitaria. Su función en una organización se describe en [PractitionerRoleEsCore](StructureDefinition-practitioner-role-es-core.html).

### Apellidos

`Practitioner.name.family` contiene los apellidos completos en su orden de presentación. Las extensiones estándar `humanname-fathers-family` y `humanname-mothers-family` permiten informar por separado el apellido paterno y el materno. Cada extensión es opcional y puede aparecer una vez por nombre. En JSON se incluyen en `name._family.extension`. Este modelo comparte las reglas de apellidos de [PatientEsCore](StructureDefinition-patient-es-core.html#apellidos) y las extensiones que usa ÚNICAS para el primer y segundo apellido. [Ejemplo de profesional](Practitioner-profesional-dos-apellidos.html) · [Perfil de ÚNICAS](https://unicas-fhir.sanidad.gob.es/StructureDefinition-UNICASPractitioner.html).

### Identificación profesional

La definición de los sistemas de identificación profesional y de los criterios para intercambiar DNI, NIE o número de colegiado queda abierta al consenso. ÚNICAS recoge el DNI y el número de colegiado como referencia para su caso de uso. [Identificadores en ÚNICAS](https://unicas-fhir.sanidad.gob.es/StructureDefinition-UNICASPractitioner.html).
