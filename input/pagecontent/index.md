FHIR IG Spain Core es un borrador de guía de implementación que define perfiles base reutilizables para el intercambio de datos sanitarios en España. La guía usa FHIR R4 (4.0.1) por su alineación con el borrador de especificaciones del European Electronic Health Record Exchange Format (EEHRxF) del Espacio Europeo de Datos de Salud (EHDS). [Consulta de la Comisión Europea][eehrxf].

### Paciente

El [perfil PatientEsCore](StructureDefinition-patient-es-core.html) deriva de [Patient (EU core)][patient-eu-core]. Cada `Patient.name` puede incluir el apellido paterno y el materno por separado mediante las extensiones estándar de FHIR R4 `humanname-fathers-family` y `humanname-mothers-family`. Cada extensión es opcional y se admite como máximo una vez por nombre. `Patient.name.family` conserva el texto completo de los apellidos en su orden de presentación. En JSON, las extensiones se incluyen en `name._family.extension`, tal como muestra el [ejemplo ficticio](Patient-paciente-dos-apellidos.html).

### Provincia en la dirección

Cada `Patient.address` puede incluir una [extensión de provincia](StructureDefinition-address-province-es.html) con el nombre de la provincia española en `valueString`. La extensión es opcional y se admite como máximo una por dirección. Siguiendo la convención de ÚNICAS, `address.district` puede contener el municipio y `address.state` la comunidad autónoma. [Perfil de paciente de ÚNICAS][unicas-patient].

La extensión de Spain Core adapta a R4 el contexto `Address` y el valor de texto de la extensión publicada por ÚNICAS en R5. Al transformar entre las dos guías, se conserva `valueString` y se sustituye la URL canónica de la extensión por la de la guía de destino. [Extensión Provincia de ÚNICAS][unicas-provincia].

### Próximos perfiles y restricciones

El trabajo previsto incluye slices de `Patient.identifier` para el DNI, la tarjeta sanitaria y los códigos autonómicos de identificación de pacientes (CIPA), así como perfiles para `Practitioner` y `PractitionerRole`.

[eehrxf]: https://ec.europa.eu/info/law/better-regulation/have-your-say/initiatives/17512-European-Health-Data-Space-specifications-for-the-European-electronic-health-exchange-format-EEHRxF-_en
[patient-eu-core]: https://hl7.eu/fhir/base/2.0.1/StructureDefinition-patient-eu-core.html
[unicas-patient]: https://unicas-fhir.sanidad.gob.es/StructureDefinition-UNICASPatient.html
[unicas-provincia]: https://unicas-fhir.sanidad.gob.es/StructureDefinition-extension-provincia.html
