Profile: PatientEsCore
Parent: $PatientEuCore
Id: patient-es-core
Title: "Paciente (Spain Core)"
Description: "Perfil base del paciente en España, derivado de Patient (EU core), con identificadores nacionales y autonómicos, apellidos paterno y materno y provincia de la dirección."

* obeys es-core-cip-aut-system
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    dni 0..1 and
    cipSns 0..1 and
    cipAutAndalucia 0..* and
    cipAutAragon 0..* and
    cipAutAsturias 0..* and
    cipAutIllesBalears 0..* and
    cipAutCanarias 0..* and
    cipAutCantabria 0..* and
    cipAutCastillaYLeon 0..* and
    cipAutCastillaLaMancha 0..* and
    cipAutCataluna 0..* and
    cipAutComunitatValenciana 0..* and
    cipAutExtremadura 0..* and
    cipAutGalicia 0..* and
    cipAutMadrid 0..* and
    cipAutMurcia 0..* and
    cipAutNavarra 0..* and
    cipAutPaisVasco 0..* and
    cipAutLaRioja 0..* and
    cipAutCeuta 0..* and
    cipAutMelilla 0..*

* identifier[dni] ^short = "Documento nacional de identidad (DNI)"
* identifier[dni].type 1..1
* identifier[dni].type = $SCT#22851000122109
* identifier[dni].system 1..1
* identifier[dni].system = "urn:oid:1.3.6.1.4.1.19126.3" (exactly)
* identifier[dni].value 1..1

* identifier[cipSns] ^short = "Código de identificación personal único del SNS (CIP-SNS)"
* identifier[cipSns].type 1..1
* identifier[cipSns].type = $SCT#1551000122105
* identifier[cipSns].system 1..1
* identifier[cipSns].system = "urn:oid:2.16.724.4.40" (exactly)
* identifier[cipSns].value 1..1

* insert CipAutSlice(cipAutAndalucia, 80724000049, Andalucía)
* insert CipAutSlice(cipAutAragon, 80724000106, Aragón)
* insert CipAutSlice(cipAutAsturias, 80724000056, Principado de Asturias)
* insert CipAutSlice(cipAutIllesBalears, 80724000148, Illes Balears)
* insert CipAutSlice(cipAutCanarias, 80724000122, Canarias)
* insert CipAutSlice(cipAutCantabria, 80724000064, Cantabria)
* insert CipAutSlice(cipAutCastillaYLeon, 80724000171, Castilla y León)
* insert CipAutSlice(cipAutCastillaLaMancha, 80724000114, Castilla-La Mancha)
* insert CipAutSlice(cipAutCataluna, 80724000015, Cataluña)
* insert CipAutSlice(cipAutComunitatValenciana, 80724000098, Comunitat Valenciana)
* insert CipAutSlice(cipAutExtremadura, 80724000130, Extremadura)
* insert CipAutSlice(cipAutGalicia, 80724000031, Galicia)
* insert CipAutSlice(cipAutMadrid, 80724000163, Comunidad de Madrid)
* insert CipAutSlice(cipAutMurcia, 80724000080, Región de Murcia)
* insert CipAutSlice(cipAutNavarra, 80724000155, Comunidad Foral de Navarra)
* insert CipAutSlice(cipAutPaisVasco, 80724000023, País Vasco)
* insert CipAutSlice(cipAutLaRioja, 80724000072, La Rioja)
* insert CipAutSlice(cipAutCeuta, 80724000189, Ceuta)
* insert CipAutSlice(cipAutMelilla, 80724000197, Melilla)

* name.family ^short = "Apellidos del paciente tal como deben presentarse"
* name.family.extension contains
    $ApellidoPaterno named apellidoPaterno 0..1 and
    $ApellidoMaterno named apellidoMaterno 0..1
* name.family.extension[apellidoPaterno] ^short = "Apellido procedente del padre"
* name.family.extension[apellidoMaterno] ^short = "Apellido procedente de la madre"

* address.extension contains AddressProvinceEs named provincia 0..1
