Instance: alergia-latex
InstanceOf: AllergyIntoleranceEsCore
Usage: #example
Title: "Alergia al látex"
Description: "Ejemplo ficticio de alergia al látex que distingue el agente causal de la manifestación de una reacción."

* patient = Reference(paciente-dos-apellidos)
* clinicalStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-clinical#active
* verificationStatus = http://terminology.hl7.org/CodeSystem/allergyintolerance-verification#confirmed
* type = #allergy
* category = #environment
* code = $SCT#111088007
* code.text = "Látex"
* reaction.manifestation = $SCT#271807003
* reaction.manifestation.text = "Erupción cutánea"
* reaction.severity = #mild
