# External statutory dependency interface register — 19 December 2026

The whole-Act model records 25 external enactments. `DomesticViolence/WholeAct.lean` now provides a typed `ExternalStatuteKey`, dependency-basis classification, candidate DVA provision/context anchors and explicit version status for all 25.

| External enactment | Dependency basis | DVA provision/context anchors | Version status |
|---|---|---|---|
| Constitution of the Republic of South Africa, 1996 | Constitutional framework | No single direct cross-reference asserted | Current text/effective interval not yet verified |
| Magistrates' Courts Act 32 of 1944 | Court definition/jurisdiction | s 1; s 4; s 12 | Not yet verified |
| Criminal Procedure Act 51 of 1977 | Criminal procedure/bail | s 6(1)(a), CPA s 60(12) | Not yet verified |
| Prevention of Family Violence Act 133 of 1993 | Historical predecessor/repeal | DVA s 22 | Historical only |
| Firearms Control Act 60 of 2000 | Weapons and Schedule | DVA s 9; Schedule | Not yet verified |
| Protection from Harassment Act 17 of 2011 | Reciprocal protection orders | DVA ss 5C, 6; Schedule | Not yet verified |
| Electronic Communications Act 36 of 2005 | ECSP definition | DVA s 5B; R.3289 reg 32 | Not yet verified |
| Electronic Communications and Transactions Act 25 of 2002 | Electronic signatures/data messages | DVA s 13(1)(b); R.3289 regs 1 and 32 | Not yet verified |
| National Health Act 61 of 2003 | Health personnel/public health establishment | DVA s 1; s 18B; reg 1 | Not yet verified |
| Older Persons Act 13 of 2006 | Older-person definition | DVA s 1; reg 1 | Not yet verified |
| Children's Act 38 of 2005 | Child/care definitions | DVA s 1; ss 4, 7, 8; Form 6A | Not yet verified |
| Mediation in Certain Divorce Matters Act 24 of 1987 | Possible mediation interface | Crosswalk not yet verified | Not yet verified |
| Maintenance Act 99 of 1998 | Maintenance relief | DVA s 7 | Not yet verified |
| Criminal Law (Sexual Offences and Related Matters) Amendment Act 32 of 2007 | Sexual-offence definition/offence interface | DVA s 1 and related offence provisions | Not yet verified |
| Prevention of and Treatment for Substance Abuse Act 70 of 2008 | Treatment/referral candidate | Exact DVA crosswalk not yet verified | Not yet verified |
| South African Police Service Act 68 of 1995 | SAPS member/oversight | DVA ss 1, 3, 18, 18A, 18B | Not yet verified |
| Civilian Secretariat for Police Service Act 2 of 2011 | Civilian oversight | DVA s 18(5); s 18B | Not yet verified |
| National Prosecuting Authority Act 32 of 1998 | Prosecution authority | DVA s 18B | Not yet verified |
| Protection of Personal Information Act 4 of 2013 | Personal-information processing | DVA ss 2A, 2B, 11; Form 6A; reg 32 (interface candidates) | Not yet verified |
| Superior Courts Act 10 of 2013 | Superior-court jurisdiction/Schedule | DVA s 12; Schedule | Not yet verified |
| South African Schools Act 84 of 1996 | Education-sector definition candidate | Exact DVA crosswalk not yet verified | Not yet verified |
| Further Education and Training Colleges Act 16 of 2006 | Education-sector definition candidate | Exact DVA crosswalk not yet verified | Not yet verified |
| Higher Education Act 101 of 1997 | Education-sector definition candidate | Exact DVA crosswalk not yet verified | Not yet verified |
| Social Service Professions Act 110 of 1978 | Social-worker definition | DVA s 1 | Not yet verified |
| Sheriffs Act 90 of 1986 | Sheriff/service actor | DVA s 13; reg 32 | Not yet verified |

## Interpretation of status

The register distinguishes an express/incorporated interface from a candidate or historical dependency. An empty anchor list is deliberate: it means the DVA provision-level crosswalk has not yet been verified, not that the enactment is irrelevant. The Prevention of Family Violence Act is retained as a historical predecessor only; it is not treated as current operative law under the DVA.

The 24 non-historical enactments are explicitly marked as lacking a verified current-version/effective interval. This avoids silently treating an old PDF or current-looking web page as the applicable law. E1's count and type coverage are now implemented; E2 remains open until each relied-on provision is authenticated, versioned and given a typed semantic interface, including commencement and later amendments.
