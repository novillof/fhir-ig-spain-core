Profile: PatientEsCore
Parent: $PatientEuCore
Id: patient-es-core
Title: "Paciente (Spain Core)"
Description: "Perfil base del paciente en España, derivado de Patient (EU core), que permite representar por separado los apellidos paterno y materno e indicar la provincia de la dirección."

* name.family ^short = "Apellidos del paciente tal como deben presentarse"
* name.family.extension contains
    $ApellidoPaterno named apellidoPaterno 0..1 and
    $ApellidoMaterno named apellidoMaterno 0..1
* name.family.extension[apellidoPaterno] ^short = "Apellido procedente del padre"
* name.family.extension[apellidoMaterno] ^short = "Apellido procedente de la madre"

* address.extension contains AddressProvinceEs named provincia 0..1
