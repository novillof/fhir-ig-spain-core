Profile: OrganizationEsCore
Parent: $OrganizationEuCore
Id: organization-es-core
Title: "Organización sanitaria (Spain Core)" 
Description: "Perfil base de las organizaciones sanitarias en España. Permite identificar los centros inscritos en REGCESS e informar la provincia de sus direcciones."

* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains regcess 0..1
* identifier[regcess] ^short = "Código nacional REGCESS del centro sanitario"
* identifier[regcess].system 1..1
* identifier[regcess].system = "urn:oid:2.16.724.4.21.5.10" (exactly)
* identifier[regcess].value 1..1

* address.extension contains AddressProvinceEs named provincia 0..1
* contact.address.extension contains AddressProvinceEs named provincia 0..1
