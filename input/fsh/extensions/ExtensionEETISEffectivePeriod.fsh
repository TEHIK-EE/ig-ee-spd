Extension: ExtensionEETISEffectivePeriod
Id: ee-tis-effective-period
Description: "Period during which something is VALID."
* ^status = #draft
* ^context[0].type = #element
* ^context[=].expression = "Location"
* ^context[+].type = #element
* ^context[=].expression = "HealthcareService"
* . ^short = "Period durinc which something (e.g licence) is VALID."
* . ^definition = "Kehtivuse ajavahemik."
* value[x] only Period
