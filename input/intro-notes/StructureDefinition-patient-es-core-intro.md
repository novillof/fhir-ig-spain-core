Este perfil deriva de [Patient (EU core)][patient-eu-core] y define cómo representar identificadores, apellidos y provincia de la dirección en Spain Core.

### Apellidos

Cada `Patient.name` puede incluir el apellido paterno y el materno por separado mediante las extensiones estándar de FHIR R4 `humanname-fathers-family` y `humanname-mothers-family`. Cada extensión es opcional y se admite como máximo una vez por nombre. `Patient.name.family` conserva el texto completo de los apellidos en su orden de presentación. En JSON, las extensiones se incluyen en `name._family.extension`, tal como muestra el [ejemplo ficticio](Patient-paciente-dos-apellidos.html).

### Provincia en la dirección

Cada `Patient.address` puede incluir una [extensión de provincia](StructureDefinition-address-province-es.html) con el nombre de la provincia española en `valueString`. La extensión es opcional y se admite como máximo una por dirección. Siguiendo la convención de ÚNICAS, `address.district` puede contener el municipio y `address.state` la comunidad autónoma. [Perfil de paciente de ÚNICAS][unicas-patient].

La extensión de Spain Core adapta a R4 el contexto `Address` y el valor de texto de la extensión publicada por ÚNICAS en R5. Al transformar entre las dos guías, se conserva `valueString` y se sustituye la URL canónica de la extensión por la de la guía de destino. [Extensión Provincia de ÚNICAS][unicas-provincia].

### Identificadores del paciente

El perfil distingue DNI, CIP-SNS y CIP-AUT. Los slices de `Patient.identifier` se identifican por `system` y permiten incluir otros sistemas. Los tres tipos son opcionales. Cada identificador de estos slices debe llevar su tipo y su valor.

| Identificador | `Identifier.system` | Código SNOMED CT de `Identifier.type` |
| --- | --- | --- |
| DNI | `urn:oid:1.3.6.1.4.1.19126.3` | `22851000122109` |
| CIP-SNS | `urn:oid:2.16.724.4.40` | `1551000122105` |
| CIP-AUT | URI del emisor en la tabla siguiente | `1571000122102` |

Los tres conceptos pertenecen a la Extensión Nacional para España de SNOMED CT. El sistema de la codificación es `http://snomed.info/sct` y la guía valida estos conceptos con la versión `20260601` de la extensión. [Extensión Nacional para España][snomed-es].

Un paciente puede tener varios CIP-AUT, incluso de un mismo emisor si conserva identificadores históricos. Usa `Identifier.use = old` para marcar un identificador antiguo y `Identifier.period` para indicar sus fechas de vigencia cuando se conozcan. El [ejemplo ficticio](Patient-paciente-dos-apellidos.html) muestra dos emisores. Para buscar un CIP-AUT con el parámetro `identifier`, usa el par `system|value`. [Búsqueda por token en FHIR R4][token-search].

#### Sistemas CIP-AUT propuestos

Las URI `urn:cite:` proceden de la guía de ÚNICAS. Se usan como valores preferidos en este borrador de Spain Core, pendientes de confirmación como URI de intercambio nacional. Cada ficha `NamingSystem` identifica el dominio del emisor. La invariante `es-core-cip-aut-system` exige que un identificador de tipo CIP-AUT use una de estas 19 URI. [Tabla de emisores de ÚNICAS][unicas-patient].

| Emisor | `Identifier.system` |
| --- | --- |
| Andalucía | [`urn:cite:80724000049`](NamingSystem-cip-aut-andalucia.html) |
| Aragón | [`urn:cite:80724000106`](NamingSystem-cip-aut-aragon.html) |
| Principado de Asturias | [`urn:cite:80724000056`](NamingSystem-cip-aut-asturias.html) |
| Illes Balears | [`urn:cite:80724000148`](NamingSystem-cip-aut-illes-balears.html) |
| Canarias | [`urn:cite:80724000122`](NamingSystem-cip-aut-canarias.html) |
| Cantabria | [`urn:cite:80724000064`](NamingSystem-cip-aut-cantabria.html) |
| Castilla y León | [`urn:cite:80724000171`](NamingSystem-cip-aut-castilla-y-leon.html) |
| Castilla-La Mancha | [`urn:cite:80724000114`](NamingSystem-cip-aut-castilla-la-mancha.html) |
| Cataluña | [`urn:cite:80724000015`](NamingSystem-cip-aut-cataluna.html) |
| Comunitat Valenciana | [`urn:cite:80724000098`](NamingSystem-cip-aut-comunitat-valenciana.html) |
| Extremadura | [`urn:cite:80724000130`](NamingSystem-cip-aut-extremadura.html) |
| Galicia | [`urn:cite:80724000031`](NamingSystem-cip-aut-galicia.html) |
| Comunidad de Madrid | [`urn:cite:80724000163`](NamingSystem-cip-aut-madrid.html) |
| Región de Murcia | [`urn:cite:80724000080`](NamingSystem-cip-aut-murcia.html) |
| Comunidad Foral de Navarra | [`urn:cite:80724000155`](NamingSystem-cip-aut-navarra.html) |
| País Vasco | [`urn:cite:80724000023`](NamingSystem-cip-aut-pais-vasco.html) |
| La Rioja | [`urn:cite:80724000072`](NamingSystem-cip-aut-la-rioja.html) |
| Ceuta | [`urn:cite:80724000189`](NamingSystem-cip-aut-ceuta.html) |
| Melilla | [`urn:cite:80724000197`](NamingSystem-cip-aut-melilla.html) |

Los OID territoriales y el OID genérico del CIP identifican entidades o categorías distintas de estos dominios. Para incorporar una URI regional como alias hará falta confirmar que identifica el mismo conjunto de valores. [Catálogo de OID del Ministerio de Sanidad][oid-sns].

[patient-eu-core]: https://hl7.eu/fhir/base/2.0.1/StructureDefinition-patient-eu-core.html
[unicas-patient]: https://unicas-fhir.sanidad.gob.es/StructureDefinition-UNICASPatient.html
[unicas-provincia]: https://unicas-fhir.sanidad.gob.es/StructureDefinition-extension-provincia.html
[oid-sns]: https://www.sanidad.gob.es/areas/saludDigital/interoperabilidadSemantica/modelClinico/CatalogoOIDs.htm
[token-search]: https://hl7.org/fhir/R4/search.html#token
[snomed-es]: https://www.sanidad.gob.es/profesionales/hcdsns/areaRecursosSem/snomed-ct/areaDescarga.htm
