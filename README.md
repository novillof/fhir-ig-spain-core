# FHIR IG Spain Core

Borrador de guía de implementación FHIR R4 (4.0.1) para definir recursos base de interoperabilidad sanitaria en España. La primera versión incluye el perfil `PatientEsCore`, derivado de `Patient (EU core)` del paquete `hl7.fhir.eu.base#2.0.1`, y un ejemplo ficticio. El perfil reutiliza las dos extensiones estándar de FHIR para apellidos paterno y materno que utiliza SERIS. [Perfil europeo][patient-eu-core].

## Compilar la guía

SUSHI genera los recursos JSON a partir de `input/fsh/` y los guarda en `fsh-generated/resources/`. [Instrucciones de instalación de SUSHI][sushi].

```sh
sushi build .
```

Para generar y validar la guía HTML, ejecuta el FHIR IG Publisher desde la raíz del repositorio. El Publisher usa `ig.ini` y genera la guía y el informe de calidad en `output/`. [Instalación del Publisher][publisher].

```sh
java -jar /ruta/a/publisher.jar -ig ig.ini
```

## Referencias

- Guías locales `fhir-ig-sescam-core` y `fhir-ig-seris-devices`.
- Guías nacionales de referencia. [FR Core (Francia)][fr-core] y [CZ Core (Chequia)][cz-core].
- Borrador europeo de especificaciones del EEHRxF. El artículo 3.2 establece el uso de R4 en las representaciones con FHIR. [Texto del borrador][eehrxf-r4] y [consulta de la Comisión Europea][eehrxf].

[patient-eu-core]: https://hl7.eu/fhir/base/2.0.1/StructureDefinition-patient-eu-core.html
[sushi]: https://fshschool.org/docs/sushi/installation/
[publisher]: https://github.com/HL7/fhir-ig-publisher
[fr-core]: https://github.com/Interop-Sante/hl7.fhir.fr.core
[cz-core]: https://hl7.cz/fhir/core/en/
[eehrxf]: https://ec.europa.eu/info/law/better-regulation/have-your-say/initiatives/17512-European-Health-Data-Space-specifications-for-the-European-electronic-health-exchange-format-EEHRxF-_en
[eehrxf-r4]: https://ec.europa.eu/info/law/better-regulation/api/download/090166e5374c0181#page=7
