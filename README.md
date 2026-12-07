# FHIR IG Spain Core

Borrador de guía de implementación FHIR R4 (4.0.1) para definir recursos base de interoperabilidad sanitaria en España. La primera versión incluye el perfil `PatientEsCore`, derivado de `Patient (EU core)` del paquete `hl7.fhir.eu.base#2.0.1`, y un ejemplo ficticio. El perfil reutiliza las dos extensiones estándar de FHIR para apellidos paterno y materno. [Perfil europeo][patient-eu-core].

## Compilar la guía

SUSHI genera los recursos JSON a partir de `input/fsh/` y los guarda en `fsh-generated/resources/`. [Instrucciones de instalación de SUSHI][sushi].

```sh
sushi build .
```

Para generar y validar la guía HTML desde la raíz del repositorio, usa `_build.sh`. Requiere Java, SUSHI y Jekyll. Si falta `input-cache/publisher.jar`, el script descarga FHIR IG Publisher 3.0.9 con `curl`. El Publisher ejecuta SUSHI y genera la guía en `output/es/index.html` y el informe de calidad en `output/qa.html`. [FHIR IG Publisher][publisher].

```sh
./_build.sh
```

## Referencias

- Borrador europeo de especificaciones del EEHRxF. El artículo 3.2 establece el uso de R4 en las representaciones con FHIR. [Texto del borrador][eehrxf-r4] y [consulta de la Comisión Europea][eehrxf].

[patient-eu-core]: https://hl7.eu/fhir/base/2.0.1/StructureDefinition-patient-eu-core.html
[sushi]: https://fshschool.org/docs/sushi/installation/
[publisher]: https://github.com/HL7/fhir-ig-publisher
[eehrxf]: https://ec.europa.eu/info/law/better-regulation/have-your-say/initiatives/17512-European-Health-Data-Space-specifications-for-the-European-electronic-health-exchange-format-EEHRxF-_en
[eehrxf-r4]: https://ec.europa.eu/info/law/better-regulation/api/download/090166e5374c0181#page=7


## Publicación

Canonical / permanent URL: https://novillof.github.io/fhir-ig-spain-core (generated with github-pages)