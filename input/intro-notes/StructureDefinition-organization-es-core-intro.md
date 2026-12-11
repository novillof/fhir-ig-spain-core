Este perfil deriva de [Organization (EU core)](https://hl7.eu/fhir/base/2.0.1/StructureDefinition-organization-eu-core.html) y representa organizaciones sanitarias, incluidos centros y entidades que los agrupan. El nombre es obligatorio y `partOf` permite indicar la organización de la que depende.

### Identificación de centros

Si el centro está inscrito en el Registro General de Centros, Servicios y Establecimientos Sanitarios (REGCESS), su código se informa en `Organization.identifier` con `system = urn:oid:2.16.724.4.21.5.10`. El slice `regcess` es opcional y admite un código por organización. Se reconoce por el sistema, con independencia del orden, y pueden coexistir identificadores autonómicos o locales. [Ficha `NamingSystem` de REGCESS](NamingSystem-regcess.html) · [Catálogo de OID del Ministerio de Sanidad](https://www.sanidad.gob.es/areas/saludDigital/interoperabilidadSemantica/modelClinico/CatalogoOIDs.htm) · [Perfil Organization de ÚNICAS](https://unicas-fhir.sanidad.gob.es/StructureDefinition-UNICASOrganization.html).

### Direcciones

Tanto `Organization.address` como `Organization.contact.address` pueden incluir una [extensión de provincia](StructureDefinition-address-province-es.html) por dirección. Para direcciones españolas se puede informar el municipio en `district`, la provincia en la extensión y la comunidad autónoma en `state`.

El [ejemplo del Centro de Salud de Sigüenza](Organization-centro-salud-ejemplo.html) usa su código REGCESS oficial, `819000177`. La vinculación con la médica del ejemplo es ficticia. [Catálogo de Centros de Atención Primaria del SNS, edición 2026](https://www.sanidad.gob.es/estadEstudios/estadisticas/sisInfSanSNS/ofertaRecursos/centrosSalud/home.htm).
