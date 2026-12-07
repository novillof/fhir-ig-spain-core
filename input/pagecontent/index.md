FHIR IG Spain Core es un borrador de guía de implementación que define perfiles base reutilizables para el intercambio de datos sanitarios en España. La guía usa FHIR R4 (4.0.1) por su alineación con el borrador de especificaciones del European Electronic Health Record Exchange Format (EEHRxF) del Espacio Europeo de Datos de Salud (EHDS). [Consulta de la Comisión Europea][eehrxf].

### Paciente

El [perfil PatientEsCore](StructureDefinition-patient-es-core.html) deriva de [Patient (EU core)][patient-eu-core]. Cada `Patient.name` puede incluir el apellido paterno y el materno por separado mediante las extensiones estándar de FHIR R4 `humanname-fathers-family` y `humanname-mothers-family`, siguiendo el modelo de SERIS. Cada extensión es opcional y se admite como máximo una vez por nombre. `Patient.name.family` conserva el texto completo de los apellidos en su orden de presentación. En JSON, las extensiones se incluyen en `name._family.extension`, tal como muestra el [ejemplo ficticio](Patient-paciente-dos-apellidos.html).

### Próximos perfiles y restricciones

El trabajo previsto incluye slices de `Patient.identifier` para el DNI, la tarjeta sanitaria y los códigos autonómicos de identificación de pacientes (CIPA), así como perfiles para `Practitioner` y `PractitionerRole`.

[eehrxf]: https://ec.europa.eu/info/law/better-regulation/have-your-say/initiatives/17512-European-Health-Data-Space-specifications-for-the-European-electronic-health-exchange-format-EEHRxF-_en
[patient-eu-core]: https://hl7.eu/fhir/base/2.0.1/StructureDefinition-patient-eu-core.html
