# DVA section 12 — jurisdiction and nationwide enforceability

**Review date:** 29 December 2026  
**Provision:** DVA s 12(1)–(3); subsections (1) and (2) substituted by Domestic Violence Amendment Act 14 of 2021, s 18.  
**Permitted-source boundary:** the substituted text's effective interval is unresolved because Act 14 of 2021 s 28(1) requires a proclamation, which is not a permitted substantive source. The model therefore uses an explicit text-version value and does not infer a commencement date.

## Statutory structure

- **s 12(1)(a):** jurisdiction where the complainant permanently or temporarily resides, studies, carries on business or is employed within the court's area.
- **s 12(1)(b):** the corresponding five connecting factors for the respondent.
- **s 12(1)(c):** jurisdiction where the cause of action arose.
- **Original s 12(1)(a)–(b):** complainant permanent/temporary residence, business or employment; respondent residence, business or employment. The original respondent limb has one respondent-residence connection.
- **Substituted s 12(1)(a)–(b):** adds study for each party and states respondent residence as permanent or temporary.
- **Original s 12(2):** removes a specific minimum-period requirement only for the complainant connection in paragraph (a).
- **Substituted s 12(2):** removes a specific minimum-period requirement for both party-connection paragraphs (a) and (b).
- **s 12(3):** a DVA protection order is enforceable throughout the Republic.

## DVA-only implementation

`DVAActOnly/Section12Jurisdiction.lean` is imported into `DomesticViolenceActCore.lean`. The module:
- enumerates the eleven substituted geographic bases (five complainant, five respondent and cause of action);
- distinguishes the original and substituted text with `DVASection12TextVersion`, without an effective-date field;
- requires a DVA-defined court and at least one allowed connection matching the court area;
- binds the complainant and respondent territorial links to the corresponding DVA s 1 defined person and the same identity;
- keeps the cause-of-action connection independent of either party's residence/study/business/employment;
- represents the original/substituted × complainant/respondent s 12(2) no-minimum-period matrix; and
- represents Republic-wide enforceability under s 12(3) separately from territorial jurisdiction.

Residence duration is not a threshold for connections to which the no-minimum-period rule applies. The referenced Magistrates' Courts Act qualification remains an opaque DVA s 1 cross-reference; no external jurisdiction rule is imported.

## Exact-head acceptance

- s 12(1)(a) complainant-definition link: full CI [52548170329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548170329) passed.
- s 12(1)(b) respondent-definition link: full CI [52548726304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548726304) passed.
- s 12(1)(c) cause-of-action route and positive/negative regressions: full CI [52548666676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548666676) passed.
- s 12(2) complete four-way version matrix and s 12(3) enforceability tests: full CI [52548895220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548895220) passed.

## Remaining limits

The s 12 semantic/model increment is accepted. The substituted text's effective interval remains unresolved under the permitted source boundary. Final Act-wide source/version reconciliation, complete reverse traceability and independent legal review remain outstanding.


## Original-version jurisdiction correction — 30 December 2026

The original Act 116/1998 s 12(1) is broader than a single respondent-residence connection. It provides jurisdiction where the complainant permanently or temporarily resides, carries on business or is employed; where the respondent resides, carries on business or is employed; or where the cause of action arose. Original s 12(2) removes a specific minimum-period requirement only for the complainant connection in s 12(1)(a). The Act 14/2021 s 18 substitution adds study to both parties' connections, splits respondent residence into permanent/temporary alternatives, and extends the no-minimum-period rule to both paragraphs (a) and (b). The active `DVASection12BasisAllowed` predicate now preserves these distinct text versions; separate positive tests cover every original connection and negative tests reject amended-only study and respondent-residence refinements in the original version. The initial CI [52633336646](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52633336646) exposed a dependent section 4 fixture that wrongly rejected original complainant temporary residence; it was corrected to use amended-only study. CI [52633786525](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52633786525) exposed finite-catalogue proof-script failures, repaired in code head `09d39320232886595c60b1ca64a227670c942ebd`. Exact-head full CI [52634418343](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52634418343) passed the full build and is completing executable inventory.


## Verification follow-up — 30 December 2026

The section 12 catalogue exactness theorem initially used a simplifier proof that failed to synthesize the required decidability for the membership/predicate equivalence. The proof is now by constructor cases and `decide`; code commit `eabee14c4745801e3457fe3f7f9493d1be09bcbf`. Exact-head full CI [52656347472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52656347472) is running. The jurisdiction correction remains pending until that exact-head run, including executable model inventory, passes.


## Decidability proof follow-up — 30 December 2026

The constructor-case `decide` proof needed an explicit local `classical` scope for the proposition-valued list-membership equivalence. Restored that scope in `5cb12338ad54d12c056dd73b78830bc173d38d9c`. Exact-head full CI [52656665808](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52656665808) passed the Lean formalisation build and is executing model inventory; acceptance is pending completion of the workflow.


## Exact-head proof verification — 30 December 2026

The subsequent exact-head build exposed a missing local `classical` scope in the substituted jurisdiction catalogue's extensionality theorem. The theorem now explicitly enters classical decidability before constructor-case simplification; the statutory catalogue and `DVASection12BasisAllowed` predicate are unchanged by this proof repair. Corrected head `c5a6b3d252458d320cd2210b9e93691fbfb29a64` passed exact-head full CI [52673462058](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52673462058), including the executable model inventory. The original and substituted catalogues remain bounded, exact model claims; AR-068 nested-unit semantic/source/version/reverse-traceability acceptance remains open.

## Independent section 1 court-definition version link — 30 December 2026

A further AR-068 nested-unit audit found that the earlier jurisdiction predicate always called the current `DVASection1CourtQualifies`, despite the court definition having three distinct enacted text states: original Act 116/1998, Act 31/2008 Schedule 1 item 1, and Act 14/2021 s 2. The original s 12 territorial text continued independently of the Act 31/2008 substitution of the s 1 court definition. The section 12 facts structure now carries `courtTextVersion : DVASection1CourtTextVersion` separately from its own `textVersion`; `DVASection12CourtHasJurisdiction`, the complainant and respondent definition bridges, and the core projection theorem consume that explicit court version. This avoids inferring the court definition from the s 12 version and preserves all three enacted states.

The section 12 jurisdiction tests establish: (1) the original family-court alternative qualifies under the original s 1 definition; (2) the same family-court-only facts fail under the Act 31/2008 and Act 14/2021 definitions; and (3) the district-magistrates-court class qualifies under the 2008 and 2021 definitions. Party-bridge regressions now bind original s 12 wording to the 2008 court definition and substituted s 12 wording to the 2021 court definition. Section 4 and section 4 capture jurisdiction fixtures carry explicit court versions. Exact-head full CI [52676418166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52676418166) passed all gates, including executable model inventory. This closes the identified model-version conflation only; AR-068 source/effective-interval/evidential/reverse-traceability review remains open.