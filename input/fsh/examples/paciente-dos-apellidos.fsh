Instance: paciente-dos-apellidos
InstanceOf: PatientEsCore
Usage: #example
Title: "Paciente con dos apellidos"
Description: "Ejemplo ficticio que conserva los apellidos completos y registra por separado el apellido paterno y el materno."

* birthDate = "1985-04-12"
* name.use = #official
* name.given = "Ana"
* name.family = "Martín Ruiz"
* name.family.extension[apellidoPaterno].valueString = "Martín"
* name.family.extension[apellidoMaterno].valueString = "Ruiz"
