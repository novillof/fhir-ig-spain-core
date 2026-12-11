Instance: profesional-dos-apellidos
InstanceOf: PractitionerEsCore
Usage: #example
Title: "Profesional sanitario con dos apellidos"
Description: "Profesional ficticia con los apellidos paterno y materno representados por separado."

* name.use = #official
* name.given = "Lucía"
* name.family = "Campos Vega"
* name.family.extension[apellidoPaterno].valueString = "Campos"
* name.family.extension[apellidoMaterno].valueString = "Vega"

Instance: centro-salud-ejemplo
InstanceOf: OrganizationEsCore
Usage: #example
Title: "Centro de Salud de Sigüenza"
Description: "Ejemplo basado en el Centro de Salud de Sigüenza y su código REGCESS oficial."

* name = "Centro de Salud de Sigüenza"
* identifier[regcess].value = "819000177"
* address.use = #work
* address.district = "Sigüenza"
* address.extension[provincia].valueString = "Guadalajara"
* address.state = "Castilla-La Mancha"

Instance: rol-profesional-atencion-primaria
InstanceOf: PractitionerRoleEsCore
Usage: #example
Title: "Rol profesional en atención primaria"
Description: "Ejemplo de una médica de familia ficticia con una vinculación simulada al Centro de Salud de Sigüenza."

* active = true
* practitioner = Reference(profesional-dos-apellidos)
* organization = Reference(centro-salud-ejemplo)
* code = $SCT#62247001
