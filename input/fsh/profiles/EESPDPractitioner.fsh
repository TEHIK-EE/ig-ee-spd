Profile: EESPDPractitioner
Parent: EEBasePractitioner
Id: ee-spd-practitioner
Title: "EE SPD Practitioner"
Description: "Tervishoiutöötaja. (Nt TTOdes töötavad tervishoiutöötajad, võrdsustatud spetsialistid ja spetsialistid, TTOdes töötavad registraatorid/assistendid,
Kiirabibrigaadi liikmed.) Healthcare professional as Practitioner in SPD"
* ^version = "1.0.0"
* ^status = #active
* ^date = "2026-11-30T15:51:42.3642317+00:00"
* name only HumanName
* name 1..1
* name.id 0..0
* name.extension 0..0
* name.use 0..0
* name.text 0..0
* name.prefix 0..0
* name.suffix 0..0
* name.period 0..0
* name ^short = "First name and given name of healthcare professional"
* name ^definition = "Tervishoiutöötaja ees- ja perekonnanimi"
* identifier 1..*
* identifier.id 0..0
* identifier.extension 0..0
* identifier.use 0..0
* identifier.type 0..0
* identifier.assigner 0..0
* identifier ^short = "Identifier of practitioner can be Estonian personal identification code or health care specialist code provided by Terviseamet, consisting of one letter and 5 numbers"
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains
    personalIdentifier 0..1 and
    specialistIdentifier 0..*
* identifier[personalIdentifier] ^short = "Personal identifier of healthcare professional"
* identifier[personalIdentifier] ^definition = "Tervishoiutöötaja (EE) isikukood"
* identifier[personalIdentifier].system = "https://fhir.ee/sid/pid/est/ni" (exactly)
* identifier[personalIdentifier].value only string
* identifier[specialistIdentifier] ^short = "Specialist code assigned from Estonian Health Board consists of one capital letter and five numbers"
* identifier[specialistIdentifier] ^definition = "Tervishoiutöötaja Terviseameti registri registreerimistõendi number. THT kood."
* identifier[specialistIdentifier].system = "https://fhir.ee/sid/pro/est/pho" (exactly) 
* identifier[specialistIdentifier].value only string
* identifier[specialistIdentifier].period ^short = "Validity period (if applicable) of the specialist code"
* identifier[specialistIdentifier].period ^definition = "Tervishoiutöötajatel Terviseameti registri registreerimistõendi kehtivus."
* gender 0..0
* qualification.id 0..0
* qualification.modifierExtension 0..0
* qualification.identifier 0..0
* qualification.code.id 0..0
* qualification.code.extension 0..0
* qualification.code.coding.id 0..0
* qualification.code.coding.extension 0..0
* qualification.code.coding.version 0..0
* qualification.code.coding.userSelected 0..0
* qualification.code.text 0..0
* qualification.issuer 0..0
* qualification.code ^binding.description = "Siia siis vastav loend." //from $erialad-VS (example)
* qualification ^slicing.discriminator.type = #value
* qualification ^slicing.discriminator.path = "code.coding.system"
* qualification ^slicing.rules = #open
* qualification contains
    specialty 0..* and
    profession 0..*
* qualification.extension contains 
    ExtensionEETISTHTCode named THTcode 0..1
* qualification.extension[THTcode] ^short = "Use this extension to represent exact THT code related to this specialty."
* qualification[specialty] ^short = "Use this extension to represent exact THT code related to this specialty."
* qualification[specialty].code.coding.system from $erialad-VS
* qualification[specialty] ^short = "ERIALA. Erialade loendist."
* qualification[profession].code.coding.system from $tervishoiutootaja-kutse-VS
* qualification[profession] ^short = "KUTSE."
* qualification[profession] ^definition = "KUTSE. MEDRE loendi koopia TermX-s. "
* birthDate 0..0
* deceased[x] 0..0
* photo 0..0
* communication 0..0
* contained 0..0
* extension 0..0
* modifierExtension 0..0
* telecom.system 1..1
* telecom.value 1..1
* telecom.use 1..1
* telecom.use = #work
* telecom.period 0..0
* telecom.id 0..0
* telecom.extension 0..0
* address 0..0