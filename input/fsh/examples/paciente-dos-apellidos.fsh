Instance: paciente-dos-apellidos
InstanceOf: PatientEsCore
Usage: #example
Title: "Paciente con dos apellidos"
Description: "Ejemplo ficticio con dos CIP-AUT, apellidos paterno y materno separados y una dirección con provincia."

* identifier[cipAutCastillaLaMancha].use = #usual
* identifier[cipAutCastillaLaMancha].type = $SCT#1571000122102
* identifier[cipAutCastillaLaMancha].value = "CLM12345678"

* identifier[cipAutCastillaYLeon].use = #old
* identifier[cipAutCastillaYLeon].type = $SCT#1571000122102
* identifier[cipAutCastillaYLeon].value = "CYL2554756326"

* birthDate = "1985-04-12"
* name.use = #official
* name.given = "Ana"
* name.family = "Martín Ruiz"
* name.family.extension[apellidoPaterno].valueString = "Martín"
* name.family.extension[apellidoMaterno].valueString = "Ruiz"

* address.use = #home
* address.district = "Sigüenza"
* address.extension[provincia].valueString = "Guadalajara"
* address.state = "Castilla-La Mancha"
