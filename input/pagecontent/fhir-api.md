Käesolevas juhendis kirjeldatakse SPD teenuse poolt toetatud FHIR otspunktid ja operatsioonid.
Toodud näidispäringud ja näidisvastused ei kajasta reaalseid andmeid aga vastavad oodatud/toetatud ressursi struktuurile.

### Toetatud ressursid ja operatsioonid

| Ressurss | read | vread | search | update | operatsioonid |
|---|:--:|:--:|:--:|:--:|---|
| PractitionerRole | ✓ | ✓ | ✓ | ✓ | `$lookup` |
| Practitioner | ✓ | ✓ | ✓ | ✓ | – |
| Organization | ✓ | ✓ | ✓ | – | – |
| Location | ✓ | ✓ | ✓ | – | – |
| HealthcareService | ✓ | ✓ | ✓ | – | – |
| OperationDefinition | ✓ | – | ✓ | – | – |

### Ressursi id

SPD ressursi id on kujul `spd-{number}`, näiteks `spd-240`. Sama kuju kasutatakse päringu URL-is
(`GET [base]/fhir/PractitionerRole/spd-240`), viidetes (`Practitioner/spd-117`) ja `_id`
otsinguparameetris (`_id=spd-240`).

---

### PractitionerRole ehk töötaja rolli pärimine

Süsteem võtab vastu töötaja rolli päringu ja tagastab isiku ja töösuhte andmed koos kontaktandmetega.
Kui isiku andmed puuduvad SPD-s, siis tehakse taustas päringud MEDRE-sse ja TÖR-i.

#### Päring id alusel

**URL**: `GET [base]/fhir/PractitionerRole/[id]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`.

#### Vastus

- **HTTP status**: 200 OK

```
HTTP/1.1 200 OK

{
    "resourceType": "PractitionerRole",
    "id": "spd-240",
    "meta": {
        "versionId": "2",
        "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role"
        ]
    },
    "period": {
        "start": "2025-09-26T00:00:00+00:00"
    },
    "practitioner": {
        "reference": "Practitioner/spd-117"
    },
    "organization": {
        "reference": "Organization/spd-14977",
        "identifier": {
          "system": "https://fhir.ee/sid/org/est/br",
          "value": "10649954"
        },
        "display": "Osaühing Näidiskliinik"
    },
    "specialty": [
        {
            "coding": [
                {
                    "system": "https://fhir.ee/CodeSystem/erialad",
                    "code": "N600",
                    "display": "ämmaemand"
                }
            ]
        },
        {
            "coding": [
                {
                    "system": "https://fhir.ee/CodeSystem/erialad",
                    "code": "N500",
                    "display": "õde"
                }
            ]
        }
    ],
    "location": [
        {
            "reference": "Location/spd-456"
        }
    ],
    "contact": [
        {
            "telecom": [
                {
                    "system": "phone",
                    "value": "+372 6977111"
                },
                {
                    "system": "email",
                    "value": "info@regionaalhaigla.ee"
                }
            ]
        }
    ]
}
```

#### Otsing

PractitionerRole otsing nõuab vähemalt parameetrit `identifier` või `_id`. Toetatud on järgmised
otsinguparameetrid:

- `identifier`: isiku identifikaator kujul `system|value`. Toetatud süsteemid:
    - `https://fhir.ee/sid/pid/est/ni` (isikukood)
    - `https://fhir.ee/sid/pro/est/pho` (arsti TAM kood, nt. D00001)
- `organization.identifier`: asutuse äriregistrikood kujul `system|value`, kus süsteem on `https://fhir.ee/sid/org/est/br`.
- `specialty`: eriala/ameti kood kujul `system|code`. Toetatud süsteemid:
    - `https://fhir.ee/CodeSystem/erialad` (eriala)
    - `https://fhir.ee/CodeSystem/ametite-klassifikaator` (amet)
- `role`: rolli kood.
- `active`: tõeväärtus (`true`/`false`).
- `_id`: ressursi SPD süsteemne id kujul `spd-{number}`.

##### Näide: päring isikukoodi alusel

**URL**: `GET [base]/fhir/PractitionerRole?identifier=https://fhir.ee/sid/pid/est/ni%7C[isikukood]&organization.identifier=https://fhir.ee/sid/org/est/br%7C[äriregistrikood]`

##### Näide: päring arsti TAM koodi alusel

**URL**: `GET [base]/fhir/PractitionerRole?identifier=https://fhir.ee/sid/pro/est/pho%7C[practitionerCode]`

#### Vastus

- **HTTP status**: 200 OK
- **Vastuse tüüp**: Bundle (searchset), mis sisaldab PractitionerRole ressursse.

```
HTTP/1.1 200 OK

{
  "resourceType": "Bundle",
  "type": "searchset",
  "total": 2,
  "link": [
    {
      "relation": "self",
      "url": "https://fhir.ee/fhir/PractitionerRole?identifier=https://fhir.ee/sid/pid/est/ni%7C48801130337&organization.identifier=https://fhir.ee/sid/org/est/br%7C10649954&_page=1"
    },
    {
      "relation": "first",
      "url": "https://fhir.ee/fhir/PractitionerRole?identifier=https://fhir.ee/sid/pid/est/ni%7C48801130337&organization.identifier=https://fhir.ee/sid/org/est/br%7C10649954&_page=1"
    },
    {
      "relation": "last",
      "url": "https://fhir.ee/fhir/PractitionerRole?identifier=https://fhir.ee/sid/pid/est/ni%7C48801130337&organization.identifier=https://fhir.ee/sid/org/est/br%7C10649954&_page=1"
    }
  ],
  "entry": [
    {
      "fullUrl": "PractitionerRole/spd-240",
      "resource": {
        "resourceType": "PractitionerRole",
        "id": "spd-240",
        "meta": {
          "versionId": "2",
          "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role"
          ]
        },
        "period": {
          "start": "2025-09-26T00:00:00+00:00"
        },
        "practitioner": {
          "reference": "Practitioner/spd-117"
        },
        "organization": {
          "reference": "Organization/spd-13507",
          "identifier": {
            "system": "https://fhir.ee/sid/org/est/br",
            "value": "10649954"
          },
          "display": "Osaühing Näidiskliinik"
        },
        "specialty": [
          {
            "coding": [
              {
                "system": "https://fhir.ee/CodeSystem/erialad",
                "code": "N600",
                "display": "ämmaemand"
              }
            ]
          },
          {
            "coding": [
              {
                "system": "https://fhir.ee/CodeSystem/erialad",
                "code": "N500",
                "display": "õde"
              }
            ]
          }
        ],
        "location": [
          {
            "reference": "Location/spd-456"
          }
        ],
        "contact": [
          {
            "telecom": [
              {
                "system": "phone",
                "value": "+372 6977111"
              },
              {
                "system": "email",
                "value": "info@regionaalhaigla.ee"
              }
            ]
          }
        ]
      }
    },
    {
      "fullUrl": "PractitionerRole/spd-241",
      "resource": {
        "resourceType": "PractitionerRole",
        "id": "spd-241",
        "meta": {
          "versionId": "1",
          "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role"
          ]
        },
        "period": {
          "start": "2025-09-26T00:00:00+00:00"
        },
        "practitioner": {
          "reference": "Practitioner/spd-117"
        },
        "organization": {
          "reference": "Organization/spd-13507",
          "identifier": {
            "system": "https://fhir.ee/sid/org/est/br",
            "value": "10649954"
          },
          "display": "Osaühing Näidiskliinik"
        },
        "code": [
          {
            "coding": [
              {
                "system": "https://fhir.ee/CodeSystem/ametite-klassifikaator",
                "code": "41100001",
                "display": "Kontoriabiline"
              }
            ]
          }
        ]
      }
    }
  ]
}
```

#### $lookup operatsioon

`$lookup` on tüübitasandi FHIR operatsioon, mis leiab töötaja rolli ning loob selle puudumisel.
Operatsioon võtab sisendiks `Parameters` ressursi ja tagastab ühe PractitionerRole ressursi.

**URL**: `POST [base]/fhir/PractitionerRole/$lookup`

Sisendparameetrid (kõik on kohustuslikud):

- `identifier`: isiku identifikaator (isikukood või TAM kood).
- `organization.identifier`: asutuse äriregistrikood kujul `system|value`, kus süsteem on `https://fhir.ee/sid/org/est/br`.
- `role`: rolli kood. Peab kuuluma väärtuste hulka
  [`autoriseerimismooduli-kasutajarollid`](https://akk.tehik.ee/classifier/resources/code-systems/autoriseerimismooduli-kasutajarollid/summary).

```
POST [base]/fhir/PractitionerRole/$lookup
Content-Type: application/fhir+json

{
  "resourceType": "Parameters",
  "parameter": [
    { "name": "identifier", "valueString": "https://fhir.ee/sid/pid/est/ni|11111111111" },
    { "name": "organization.identifier", "valueString": "https://fhir.ee/sid/org/est/br|10649954" },
    { "name": "role", "valueString": "ADMIN" }
  ]
}
```

#### Vastus

- **HTTP status**: 200 OK
- **Vastuse tüüp**: üks PractitionerRole ressurss (mitte Bundle). Kui rolli ei leita ega looda, tagastatakse tühi vastus.

```
HTTP/1.1 200 OK

{
    "resourceType": "PractitionerRole",
    "id": "spd-123",
    "meta": {
        "versionId": "1",
        "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role"
        ]
    },
    "period": {
        "start": "2025-09-26T00:00:00+00:00"
    },
    "practitioner": {
        "reference": "Practitioner/spd-12345"
    },
    "organization": {
        "reference": "Organization/spd-678",
        "identifier": {
          "system": "https://fhir.ee/sid/org/est/br",
          "value": "10649954"
        },
        "display": "Osaühing Näidiskliinik"
    },
    "code": [
        {
            "coding": [
                {
                    "system": "https://fhir.ee/CodeSystem/autoriseerimismooduli-kasutajarollid",
                    "code": "ADMIN",
                    "display": "Asutuse kasutajate haldur"
                }
            ]
        }
    ],
    "location": [
        {
            "reference": "Location/spd-456"
        }
    ],
    "contact": [
        {
            "telecom": [
                {
                    "system": "phone",
                    "value": "+372 6977111"
                },
                {
                    "system": "email",
                    "value": "info@regionaalhaigla.ee"
                }
            ]
        }
    ]
}
```

#### Ajaloo päring

**URL**: `GET [base]/fhir/PractitionerRole/[id]/_history/[version]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`
- `version`: ressursi versioon

#### Vastus

- **HTTP status**: 200 OK

```
HTTP/1.1 200 OK

{
    "resourceType": "PractitionerRole",
    "id": "spd-240",
    "meta": {
        "versionId": "1",
        "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-role"
        ]
    },
    "period": {
        "start": "2025-09-26T00:00:00+00:00"
    },
    "practitioner": {
        "reference": "Practitioner/spd-117"
    },
    "organization": {
        "reference": "Organization/spd-14977",
        "identifier": {
          "system": "https://fhir.ee/sid/org/est/br",
          "value": "10649954"
        },
        "display": "Osaühing Näidiskliinik"
    },
    "specialty": [
        {
            "coding": [
                {
                    "system": "https://fhir.ee/CodeSystem/erialad",
                    "code": "N600",
                    "display": "ämmaemand"
                }
            ]
        },
        {
            "coding": [
                {
                    "system": "https://fhir.ee/CodeSystem/erialad",
                    "code": "N500",
                    "display": "õde"
                }
            ]
        }
    ],
    "location": [
        {
            "reference": "Location/spd-456"
        }
    ],
    "contact": [
        {
            "telecom": [
                {
                    "system": "phone",
                    "value": "+372 6977111"
                },
                {
                    "system": "email",
                    "value": "info@regionaalhaigla.ee"
                }
            ]
        }
    ]
}
```

---

### Practitioner ehk teenusosutaja isiku päring

Võtab vastu teenuseosutaja isiku päringu ja tagastab isiku andmed koos eriala ja/või ameti andmetega.
Kui isiku andmed puuduvad SPD-s, siis tehakse taustas päringud MEDRE-sse ja TÖR-i.

Olenevalt päringu õigustest võidakse tagastada kas täielik või piiratud profiil:
`https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner` või
`https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner-limited`.

#### Päring id alusel

**URL**: `GET [base]/fhir/Practitioner/[id]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`. Isikukood ja TAM koodid on leitavad ressursi `identifier` väljalt.

#### Otsing

**URL**: `GET [base]/fhir/Practitioner?identifier=[system]%7C[value]`

- `identifier`: isiku identifikaator kujul `system|value`. Toetatud süsteemid:
    - `https://fhir.ee/sid/pid/est/ni` (isikukood)
    - `https://fhir.ee/sid/pro/est/pho` (TAM kood)
- `_id`: ressursi SPD süsteemne id kujul `spd-{number}` (lisaks `identifier`-le).

#### Ajaloo päring

On võimalik pärida varasemat versiooni ressursist kasutades ajaloo päringut.

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`
- `version`: ressursi versioon

**URL**: `GET [base]/fhir/Practitioner/[id]/_history/[version]`

#### Vastus

- **HTTP status**: 200 OK

```
HTTP/1.1 200 OK

{
    "resourceType": "Practitioner",
    "id": "spd-4",
    "meta": {
        "versionId": "11",
        "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-practitioner"
        ]
    },
    "language": "et",
    "identifier": [
        {
            "system": "https://fhir.ee/sid/pid/est/ni",
            "value": "11111111111"
        },
        {
            "system": "https://fhir.ee/sid/pro/est/pho",
            "value": "P00137",
            "period": {
                "start": "2005-09-28T00:00:00+00:00"
            }
        }
    ],
    "name": [
        {
            "family": "2d515779Pnimi",
            "given": [
                "2d515779Enimi"
            ]
        }
    ],
    "qualification": [
        {
            "extension": [
                {
                    "url": "https://fhir.ee/spd/StructureDefinition/ee-tis-tht-code",
                    "valueString": "P00137"
                }
            ],
            "code": {
                "coding": [
                    {
                        "system": "https://fhir.ee/CodeSystem/erialad",
                        "code": "P100",
                        "display": "proviisor"
                    }
                ]
            },
            "period": {
                "start": "2005-09-28T00:00:00+00:00"
            }
        },
        {
            "extension": [
                {
                    "url": "https://fhir.ee/spd/StructureDefinition/ee-tis-tht-code",
                    "valueString": "P00137"
                }
            ],
            "code": {
                "coding": [
                    {
                        "system": "https://fhir.ee/CodeSystem/medre-tervishoiutootaja-kutse",
                        "code": "K19",
                        "display": "Proviisor"
                    }
                ]
            },
            "period": {
                "start": "2005-09-28T00:00:00+00:00"
            }
        }
    ]
}
```

---

### Organization ehk asutuse päring

Süsteem võtab vastu asutuse päringu ja tagastab päringu vastuses asutuse ja tegevuslubade andmed.
Kui asutuse andmed puuduvad SPD-s, siis tehakse taustas asutuse päring MEDRE-sse ja Ravimikäitlejate andmekogusse.

#### Päring id alusel

**URL**: `GET [base]/fhir/Organization/[id]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`. Asutuse kood on leitav ressursi `identifier` väljalt.

#### Otsing

Otsing nõuab vähemalt ühte parameetrit. Toetatud parameetrid:

- `identifier`: asutuse identifikaator kujul `system|value`, nt. äriregistri kood
  `https://fhir.ee/sid/org/est/br%7C90006399`.
- `name`: asutuse nimi (osaline, tõstutundetu otsing).
- `_id`: ressursi SPD süsteemne id kujul `spd-{number}`.

**URL**: `GET [base]/fhir/Organization?identifier=https://fhir.ee/sid/org/est/br%7C[code]`

#### Ajaloo päring

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`
- `version`: ressursi versioon

**URL**: `GET [base]/fhir/Organization/[id]/_history/[version]`

#### Vastus

- **HTTP status**: 200 OK

```
HTTP/1.1 200 OK

{
    "resourceType": "Organization",
    "id": "spd-14977",
    "meta": {
        "versionId": "11",
        "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-organization"
        ]
    },
    "identifier": [
        {
            "system": "https://fhir.ee/sid/org/est/br",
            "value": "10649954"
        }
    ],
    "active": true,
    "type": [
        {
            "coding": [
                {
                    "system": "https://fhir.ee/CodeSystem/organisatsiooni-tyyp",
                    "code": "prov"
                }
            ]
        }
    ],
    "name": "Osaühing Näidiskliinik",
    "contact": [
        {
            "telecom": [
                {
                    "system": "phone",
                    "value": "+372 6000000",
                    "use": "work"
                },
                {
                    "system": "email",
                    "value": "info@naidiskliinik.ee",
                    "use": "work"
                }
            ]
        }
    ],
    "qualification": [
        {
            "identifier": [
                {
                    "system": "https://fhir.ee/sid/org/est/fi",
                    "value": "L01935"
                }
            ],
            "code": {
                "coding": [
                    {
                        "system": "https://fhir.ee/CodeSystem/medre-tegevusloa-liik",
                        "code": "1",
                        "display": "Eriarstiabi teenus"
                    }
                ]
            },
            "period": {
                "start": "2009-09-11T00:00:00+00:00"
            }
        },
        {
            "identifier": [
                {
                    "system": "https://fhir.ee/sid/org/est/fi",
                    "value": "L06084"
                }
            ],
            "code": {
                "coding": [
                    {
                        "system": "https://fhir.ee/CodeSystem/medre-tegevusloa-liik",
                        "code": "1",
                        "display": "Eriarstiabi teenus"
                    }
                ]
            },
            "period": {
                "start": "2025-09-26T00:00:00+00:00"
            }
        }
    ]
}
```

---

### Location ehk asukoha päring

Tagastab tegevuskoha (asukoha) andmed koos aadressi, kontaktandmete ja kehtivusajaga.
Aadressiandmed (sh ADS aadressi id ja OID) loetakse SPD kohalikust aadressitabelist, mida uuendatakse
öise Aadressiandmete süsteemi (ADS) sünkroniseerimisega — vt
[Taustsünkroniseerimine välisregistritega](sunkroniseerimine.html). Vastuse koostamisel ADS-i reaalajas
ei pärita. Ajaloopäring (`vread`) tagastab aadressi, mis salvestati koos vastava versiooniga.

#### Päring id alusel

**URL**: `GET [base]/fhir/Location/[id]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`.

#### Otsing

Otsing nõuab vähemalt ühte põhifiltrit. Toetatud parameetrid:

- Põhifiltrid (vähemalt üks nõutud):
    - `organization.identifier`: asutuse äriregistrikood kujul `system|value`, kus süsteem on `https://fhir.ee/sid/org/est/br`.
    - `identifier`: ADS aadressi id.
    - `_id`: ressursi SPD süsteemne id kujul `spd-{number}`.
    - `practitionerRole`: PractitionerRole id kujul `spd-{number}`.
    - `addressCode`: aadressi kood.
- Lisafiltrid:
    - `licenseType`: tegevusloa liik (komaga eraldatud väärtused).
    - `status`: asukoha staatus. Toetatud on ainult väärtus `active`.

**URL**: `GET [base]/fhir/Location?organization.identifier=https://fhir.ee/sid/org/est/br%7C[äriregistrikood]`

#### Ajaloo päring

**URL**: `GET [base]/fhir/Location/[id]/_history/[version]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`
- `version`: ressursi versioon

#### Vastus

- **HTTP status**: 200 OK

```
HTTP/1.1 200 OK

{
    "resourceType": "Location",
    "id": "spd-773",
    "meta": {
        "versionId": "2",
        "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-location"
        ]
    },
    "extension": [
        {
            "url": "https://fhir.ee/spd/StructureDefinition/ee-tis-effective-period",
            "valuePeriod": {
                "start": "2023-03-27T00:00:00+00:00"
            }
        }
    ],
    "status": "active",
    "name": "Hiiu maakond, Hiiumaa vald, Käina alevik, Hiiu mnt 4/1",
    "address": {
        "extension": [
            {
                "url": "https://fhir.ee/base/StructureDefinition/ee-ads-adr-id",
                "valueCoding": {
                    "system": "https://fhir.ee/base/CodeSystem/ads-adr-id",
                    "code": "3449895"
                }
            },
            {
                "url": "https://fhir.ee/base/StructureDefinition/ee-ads-oid",
                "valueCoding": {
                    "system": "https://fhir.ee/base/CodeSystem/ads-oid",
                    "code": "ME01142691"
                }
            },
            {
                "url": "http://hl7.org/fhir/StructureDefinition/address-official",
                "valueBoolean": true
            }
        ],
        "use": "work",
        "type": "physical",
        "text": "Hiiu maakond, Hiiumaa vald, Käina alevik, Hiiu mnt 4/1",
        "country": "EE"
    },
    "managingOrganization": {
        "reference": "Organization/spd-253"
    }
}
```

---

### HealthcareService ehk tervishoiuteenuse päring

Tagastab asutuse osutatava tervishoiuteenuse andmed koos teenuse tüübi, kehtivusaja, asukohtade ja
kontaktandmetega.

#### Päring id alusel

**URL**: `GET [base]/fhir/HealthcareService/[id]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`.

#### Otsing

Otsing nõuab vähemalt ühte põhifiltrit. Toetatud parameetrid:

- Põhifiltrid (vähemalt üks nõutud):
    - `_id`: ressursi SPD süsteemne id kujul `spd-{number}`.
    - `service-type`: teenuse tüübi kood.
    - `organization.identifier`: asutuse äriregistrikood kujul `system|value`, kus süsteem on `https://fhir.ee/sid/org/est/br`.
    - `license`: tegevusloa kood.
    - `location`: asukoha viide kujul `Location/spd-{number}`.
- Lisafilter:
    - `active`: tõeväärtus (`true`).

**URL**: `GET [base]/fhir/HealthcareService?organization.identifier=https://fhir.ee/sid/org/est/br%7C[äriregistrikood]`

#### Ajaloo päring

**URL**: `GET [base]/fhir/HealthcareService/[id]/_history/[version]`

- `id`: ressursi SPD süsteemne id kujul `spd-{number}`
- `version`: ressursi versioon

#### Vastus

- **HTTP status**: 200 OK

```
HTTP/1.1 200 OK

{
    "resourceType": "HealthcareService",
    "id": "spd-789",
    "meta": {
        "versionId": "2",
        "profile": [
            "https://fhir.ee/spd/StructureDefinition/ee-spd-healthcare-service"
        ]
    },
    "extension": [
        {
            "url": "https://fhir.ee/spd/StructureDefinition/ee-tis-effective-period",
            "valuePeriod": {
                "start": "2025-09-26T00:00:00+00:00"
            }
        }
    ],
    "active": true,
    "providedBy": {
        "reference": "Organization/spd-678"
    },
    "type": [
        {
            "coding": [
                {
                    "system": "https://fhir.ee/CodeSystem/medre-tegevusalaga-seotud-teenus",
                    "code": "T0001",
                    "display": "Üldarstiabi"
                }
            ]
        }
    ],
    "location": [
        {
            "reference": "Location/spd-456"
        }
    ],
    "contact": [
        {
            "telecom": [
                {
                    "system": "phone",
                    "value": "+372 6171300"
                },
                {
                    "system": "email",
                    "value": "info@regionaalhaigla.ee"
                }
            ]
        }
    ]
}
```

---

### OperationDefinition ehk toetatud operatsioonide pärimine

Tagastab loendi operatsioonidest, mida SPD FHIR API toetab (nt `PractitionerRole/$lookup`).
Kasutatav liidese avastamiseks (API discovery) – klient saab kontrollida, milliseid operatsioone
server toetab, ilma operatsiooni ennast käivitamata.

#### Otsing

**URL**: `GET [base]/fhir/OperationDefinition`

Otsing ei nõua parameetreid – tagastatakse kõik SPD poolt toetatud operatsioonid.

#### Vastus

- **HTTP status**: 200 OK
- **Vastuse tüüp**: Bundle (searchset), mis sisaldab OperationDefinition ressursse.

```
HTTP/1.1 200 OK

{
    "resourceType": "Bundle",
    "type": "searchset",
    "total": 1,
    "link": [
        {
            "relation": "self",
            "url": "https://tis.dev.tehik.ee/fhir/OperationDefinition?_page=1"
        },
        {
            "relation": "first",
            "url": "https://tis.dev.tehik.ee/fhir/OperationDefinition?_page=1"
        },
        {
            "relation": "last",
            "url": "https://tis.dev.tehik.ee/fhir/OperationDefinition?_page=1"
        }
    ],
    "entry": [
        {
            "fullUrl": "OperationDefinition/practitioner-role-lookup",
            "resource": {
                "resourceType": "OperationDefinition",
                "id": "practitioner-role-lookup",
                "url": "https://fhir.ee/spd/OperationDefinition/practitioner-role-lookup",
                "version": "1.0.0",
                "name": "EESPDPractitionerRoleLookup",
                "title": "PractitionerRole Lookup Operation",
                "status": "active",
                "kind": "operation",
                "experimental": false,
                "date": "2026-03-02T12:09:32+00:00",
                "publisher": "TEHIK",
                "contact": [
                    {
                        "name": "TEHIK",
                        "telecom": [
                            {
                                "system": "url",
                                "value": "https://tehik.ee"
                            },
                            {
                                "system": "email",
                                "value": "abi@tehik.ee"
                            }
                        ]
                    }
                ],
                "description": "The lookup operation for PractitionerRole resources.",
                "affectsState": false,
                "code": "lookup",
                "resource": [
                    "PractitionerRole"
                ],
                "system": false,
                "type": true,
                "instance": false,
                "parameter": [
                    {
                        "name": "identifier",
                        "use": "in",
                        "min": 1,
                        "max": "1",
                        "documentation": "The identifier of the practitioner as system|code.",
                        "type": "string"
                    },
                    {
                        "name": "organization.identifier",
                        "use": "in",
                        "min": 1,
                        "max": "1",
                        "documentation": "The organization's business registry code as system|code (system must be https://fhir.ee/sid/org/est/br).",
                        "type": "string"
                    },
                    {
                        "name": "role",
                        "use": "in",
                        "min": 1,
                        "max": "1",
                        "documentation": "Role name of practitioner, e.g. 'receptionist'.",
                        "type": "string"
                    },
                    {
                        "name": "return",
                        "use": "out",
                        "min": 1,
                        "max": "1",
                        "documentation": "The found or created PractitionerRole resource.",
                        "type": "PractitionerRole"
                    }
                ]
            }
        }
    ]
}
```