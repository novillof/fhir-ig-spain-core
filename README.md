# FHIR IG Spain Core

Borrador de guía de implementación FHIR R4 (4.0.1) para demostrar la viabilidad de una guía base de ámbito nacional y facilitar el consenso con las comunidades autónomas, el Ministerio de Sanidad y el resto de actores involucrados en la interoperabilidad a nivel nacional. Incluye perfiles de paciente, profesional sanitario, rol profesional, organización sanitaria y alergias e intolerancias derivados de HL7 Europe Base and Core 2.0.1, con ejemplos de uso. [Guía europea][eu-core].

## Compilar la guía

SUSHI genera los recursos JSON a partir de `input/fsh/` y los guarda en `fsh-generated/resources/`. [Instrucciones de instalación de SUSHI][sushi].

```sh
sushi build .
```

Para generar y validar la guía HTML desde la raíz del repositorio, usa `_build.sh`. Requiere Java, SUSHI, Jekyll y `curl`. En cada ejecución consulta en GitHub la última versión estable de FHIR IG Publisher y reutiliza el JAR de esa versión si ya está en `input-cache/`. El Publisher ejecuta SUSHI y genera la guía en `output/es/index.html` y el informe de calidad en `output/qa.html`. [FHIR IG Publisher][publisher].

```sh
./_build.sh
```

## Referencias

- Borrador europeo de especificaciones del EEHRxF. El artículo 3.2 establece el uso de R4 en las representaciones con FHIR. [Texto del borrador][eehrxf-r4] y [consulta de la Comisión Europea][eehrxf].

[eu-core]: https://hl7.eu/fhir/base/2.0.1/index.html
[sushi]: https://fshschool.org/docs/sushi/installation/
[publisher]: https://github.com/HL7/fhir-ig-publisher
[eehrxf]: https://ec.europa.eu/info/law/better-regulation/have-your-say/initiatives/17512-European-Health-Data-Space-specifications-for-the-European-electronic-health-exchange-format-EEHRxF-_en
[eehrxf-r4]: https://ec.europa.eu/info/law/better-regulation/api/download/090166e5374c0181#page=7


## Publicación

Canonical / permanent URL: https://novillof.github.io/fhir-ig-spain-core (generated with github-pages)
