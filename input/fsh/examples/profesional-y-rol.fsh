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
InstanceOf: $OrganizationEuCore
Usage: #example
Title: "Centro de salud de ejemplo"
Description: "Organización ficticia en la que ejerce la profesional del ejemplo."

* name = "Centro de Salud de Ejemplo"

Instance: rol-profesional-atencion-primaria
InstanceOf: PractitionerRoleEsCore
Usage: #example
Title: "Rol profesional en atención primaria"
Description: "Ejemplo ficticio del rol de una médica de familia en un centro de salud."

* active = true
* practitioner = Reference(profesional-dos-apellidos)
* organization = Reference(centro-salud-ejemplo)
* code = $SCT#62247001
