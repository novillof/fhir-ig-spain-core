Este perfil deriva de [PractitionerRole (EU core)](https://hl7.eu/fhir/base/2.0.1/StructureDefinition-practitionerRole-eu-core.html). Al informar `practitioner`, la referencia apunta a [PractitionerEsCore](StructureDefinition-practitioner-es-core.html). La referencia `organization` sigue el perfil europeo Organization (EU core). El [ejemplo de atención primaria](PractitionerRole-rol-profesional-atencion-primaria.html) vincula una médica de familia con un centro ficticio.

### Categoría profesional y centro

ÚNICAS representa la categoría profesional en `PractitionerRole.code` y contempla el identificador REGCESS del centro en `organization.identifier`. Ambos sirven como referencia para discutir una terminología de roles y una identificación de centros comunes. [Perfil PractitionerRole de ÚNICAS](https://unicas-fhir.sanidad.gob.es/StructureDefinition-UNICASPractitionerRole.html).
