Profile: CipAutEsIdentifier
Parent: Identifier
Id: cip-aut-es
Title: "Identificador CIP-AUT (Spain Core)"
Description: "Código de identificación del paciente asignado por una administración sanitaria autonómica."
* type 1..1
* type from CipAutIdentifierTypeEs (required)
* type = $SCT#1571000122102
* system 1..1
* value 1..1

ValueSet: CipAutIdentifierTypeEs
Id: cip-aut-identifier-type-es
Title: "Tipo de identificador CIP-AUT"
Description: "Concepto SNOMED CT para el código de identificación del paciente en la comunidad autónoma."
* ^experimental = false
* include $SCT|http://snomed.info/sct/900000001000122104/version/20260601#1571000122102

RuleSet: CipAutSlice(slice, cite, territory)
* identifier[{slice}] only CipAutEsIdentifier
* identifier[{slice}] ^short = "CIP-AUT de {territory}"
* identifier[{slice}].system = "urn:cite:{cite}" (exactly)

Invariant: es-core-cip-aut-system
Description: "Los identificadores de tipo CIP-AUT deben usar uno de los sistemas de identificación autonómicos contemplados por la guía."
Severity: #error
Expression: """
  identifier.where(
    type.coding.where(
      (system = 'http://snomed.info/sct' or system = 'http://snomed.info/sct/900000001000122104')
      and code = '1571000122102'
    ).exists()
  ).all(
    system.hasValue() and system.matches(
      '^urn:cite:(80724000049|80724000106|80724000056|80724000148|80724000122|80724000064|80724000171|80724000114|80724000015|80724000098|80724000130|80724000031|80724000163|80724000080|80724000155|80724000023|80724000072|80724000189|80724000197)$'
    )
  )
  """
