# Section 1 — institutional, prescribed-matter and repository definitions

**Audit date:** 19 December 2026  
**Primary source:** Domestic Violence Act 116 of 1998, s 1(1), official Justice consolidation updated to GG 48419 (14 April 2023), especially the definitions of “capture”, “clerk of the court”, “court”, “Director-General”, “integrated electronic repository”, “Minister”, “peace officer”, “prescribed”, “protection order”, “sheriff” and “social worker”.

## Formalised imported definitions

| DVA term | Exact statutory qualification represented |
|---|---|
| Court | Magistrates' court for a district contemplated by the Magistrates' Courts Act 1944. |
| Clerk of the court | Clerk appointed under s 13 of the Magistrates' Courts Act, including an assistant clerk so appointed. |
| Sheriff | Sheriff appointed under s 2(1) of the Sheriffs Act 1986, or acting sheriff appointed under s 5(1). |
| Social worker | Person registered under s 17 of the Social Service Professions Act 1978. |
| Peace officer | Person who qualifies as a peace officer under s 1 of the Criminal Procedure Act 1977. |
| SAPS member | Member within s 1 of the South African Police Service Act 1995. |
| Director-General | Director-General: Justice and Constitutional Development. |
| Minister | Cabinet member responsible for administration of justice. |

The model does not duplicate or reinterpret the external Acts' substantive qualification rules. It treats them as externally evidenced predicates and keeps each incorporation tied to its specific statutory provision.

## Repository and defined legal terms

“Capture” is represented as storing a document in the integrated electronic repository using both the manner and format provided for in directives under s 6A(3)(i). It is not modelled as an arbitrary upload. The integrated repository predicate is tied to its statutory purpose: domestic-violence protection orders. This is a definition-level model; it does not deem s 6A commenced. The separate commencement gate remains controlling.

“Prescribed” is represented as a matter provided for by a regulation made under s 19. “This Act” includes regulations.

“Protection order” is context-sensitive: it covers an order issued under s 5 or s 6, but when the term is used in s 6 an interim protection order is excluded. The model preserves that contextual qualification rather than treating every interim order as a final order.

## Verification

DomesticViolence/Definitions.lean adds the corresponding qualification structures and predicates. DomesticViolence/Verification.lean includes positive/negative tests for district-court scope, assistant-clerk and acting-sheriff routes, external registration/office predicates, capture's manner/format/storage conditions, repository purpose and the section 6 contextual exclusion for interim orders.

## Boundaries

The incorporated external legal tests remain evidence inputs: the Magistrates' Courts Act, Sheriffs Act, Social Service Professions Act, Criminal Procedure Act and SAPS Act each require current-version and provision-level analysis under E1–E2. The identity and appointment of the current Director-General and Minister remain effective-dated office-holder matters; A4 addresses the ministerial portfolio transfer, not every office-holder succession. Section 6A's not-yet-verified commencement status remains separate from this definitional model.


## Section 1 clerk definition linked to operative duties — 20 December 2026

The section 1 definition of “clerk of the court” is an incorporated identity: a clerk appointed under section 13 of the Magistrates' Courts Act 1944, including an assistant clerk so appointed. The qualification predicate in `DomesticViolence/Definitions.lean` already represented those two alternatives. The cross-section model now connects that qualification to the operative DVA uses that had previously been represented only by role labels or unqualified duty facts:

| DVA provision | Clerk use connected to the section 1 qualification | Lean link |
|---|---|---|
| s 4(2), s 4(7)(a)–(b), s 4A(4), and s 4A(9) | Explain relief and criminal-complaint rights to qualifying unrepresented applicants; capture application material; immediately submit the ordinary-route application and supporting affidavits; submit the s 4A application as soon as reasonably possible; maintain the notice-lifecycle repository and filing records. | `Section4ClerkDefinitionLink`; `Section4AClerkContinuityLink` binds the same qualified clerk across s 4A(4) and the s 4A(6)–(11) notice lifecycle; `Section4ANoticeLifecycleCaptureLink` binds s 4A(9) capture to that same qualified clerk and identity. |
| s 5(7)–(8) | Capture service returns, notify/serve the complainant, and forward certified order/warrant copies to the complainant's chosen police station. | `Section5ClerkDefinitionLink` |
| s 10(3) | Forward prescribed variation/set-aside notice to complainant and respondent. | `Section10ClerkDefinitionLink` |
| s 13(1)(a) | Where the clerk is the selected service actor, the actor must meet the statutory clerk definition; sheriff and peace-officer alternatives remain distinct. | `Section13ClerkDefinitionLink` |

The wrappers in `DomesticViolence/WholeAct.lean` require `IsDvaClerkOfCourt` as a qualification condition alongside the relevant existing duty predicate. The section 13 wrapper applies the qualification condition only when the clerk actor is selected; it does not accidentally constrain the sheriff or peace-officer routes. Verification includes projections preserving the qualification, rejection of an unappointed person, and confirmation that an assistant clerk appointed under the same statutory route remains included.

**Boundary:** this is an identity-to-actor reconciliation for the listed provisions, not a claim that every use of “clerk” in the Act or delegated instruments has been exhaustively audited. External Magistrates' Courts Act qualification remains an evidenced input; no attempt is made to formalise that Act. Exact code-head CI passed in run 50563683601 for commit `7a1b76eecc2b69fb80f39c880a3a3f8d2b88d11f`.


## Section 13 sheriff and peace-officer actor qualification links — 22 December 2026

The s 1 definitions of “sheriff” and “peace officer” were already represented by `IsDvaSheriff` and `IsDvaPeaceOfficer`, and s 13(1)(a) already constrained service actors to the enumerated clerk, sheriff or peace-officer alternatives. The missing connection was between the selected sheriff/peace-officer role and the corresponding s 1 qualification.

`Section13SheriffDefinitionLink` and `Section13PeaceOfficerDefinitionLink` in `DomesticViolence/WholeAct.lean` now require the selected s 13 actor to satisfy the corresponding defined-term predicate. The links are conditional on the actor actually being the sheriff or peace officer; they do not impose those qualifications on the other statutory service routes. The underlying immediate-service, person-affected and prescribed-manner requirements remain independently required by `Section13ServiceCompliant`.

`Verification.lean` adds projection regressions for both actor links, rejects an unappointed sheriff and an unqualified peace officer, and confirms the statutory acting-sheriff appointment alternative. The external Sheriffs Act and Criminal Procedure Act qualification rules remain evidence inputs; this change does not formalise either external Act.

**DVA anchor:** s 1(1) definitions of “sheriff” and “peace officer”; s 13(1)(a).  
**Checklist:** A5.  
**Boundary:** this closes the s 13 actor-qualification link for these two roles only. It does not claim every sheriff/peace-officer occurrence elsewhere in the Act has been reconciled, nor does it close E2 external-version currency. Exact code-head CI passed in run 51035192475 for commit `35422f47373708c5cc707c883f4b098934ee07bd` (build, proof-hole scan, whitespace, Lake resolution and executable inventory). Subsequent documentation-only commits do not alter the verified Lean source.


## Section 5 and section 6 service-actor consumer links — 22 December 2026

The section 1 definitions of clerk, sheriff and peace officer are now connected not only to section 13's closed actor list, but also to the actual service-event consumers in ss 5(3)(a) and 6(5).

DvaServiceActorDefinitionLink in DomesticViolence/WholeAct.lean carries a typed section 13 service event and the three possible incorporated qualifications. A selected peace officer must both satisfy the Criminal Procedure Act s 1 qualification input and be identified by the court. The section 5 wrapper links that event to the respondent-service event in the interim service packet. The section 6 wrapper keeps respondent and complainant service events distinct and qualifies the selected actor for each. Both links retain section 13's immediate-service, place, person-affected and prescribed-manner conditions.

The section 6 administration predicate in DomesticViolence/FinalOrders.lean now requires its existing servedByClerkSheriffOrIdentifiedPeaceOfficer field; previously that field was present in the structure but omitted from the compliance predicate. Regressions cover missing actor authorisation, an unappointed sheriff, and a peace officer who is qualified under the incorporated CPA definition but has not been identified by the court.

**DVA anchors:** s 1(1) definitions of “clerk of the court”, “sheriff” and “peace officer”; ss 5(3)(a), 6(5), 13(1)(a).  
**Checklist:** A5.  
**Boundary:** the service-event identity correspondence is represented as an explicit proposition-valued input; the model does not infer from an aggregate service flag which person performed the service. External qualification rules remain evidence inputs. A5 remains partial pending full use reconciliation and external-version intervals. Exact-head CI passed in run 51036752145 for code commit fabf7cbbc623cb5597c67b7ace2f31667f456106; the subsequent documentation commits do not alter Lean source.


## Section 3 peace-officer consumer links — 22 December 2026

The s 1 peace-officer definition is now linked to all three section 3 operative routes: discretionary arrest under s 3(1), mandatory arrest under s 3(2), and assistance by a responding non-SAPS peace officer under s 3(3). Section3ArrestDefinitionLink exposes separate linked predicates for the two arrest thresholds; Section3AssistanceDefinitionLink retains the existing response and non-SAPS conditions. Each link expressly identifies the qualified person as the same officer represented in the operative facts.

Verification proves the qualification projections and rejects an unqualified person on both arrest and assistance routes. The Criminal Procedure Act s 1 qualification remains an evidenced external input; no general CPA formalisation is undertaken.

**DVA anchors:** s 1(1) “peace officer”; s 3(1)–(3).  
**Checklist:** A5.  
**Boundary:** this closes the identified section 3 uses only. It does not establish the currency of the incorporated CPA definition or complete the whole-Act peace-officer use audit. Exact-head CI status is recorded in docs/COMPLETION_PROGRESS.md.


## Section 3 peace-officer definition-use links — 22 December 2026

The section 1 definition of “peace officer” incorporates the Criminal Procedure Act 1977 s 1 qualification. Its use in DVA s 3 was represented by a role proposition in the arrest and assistance facts, but was not yet connected to that qualification. `Section3ArrestDefinitionLink` now connects the same attending officer to the qualification for both s 3(1) discretionary arrest and s 3(2) mandatory arrest; the linked predicates preserve the distinct reasonable-suspicion and reasonable-grounds-belief thresholds. `Section3AssistanceDefinitionLink` connects the responding non-SAPS officer under s 3(3) to the same incorporated qualification while retaining the response and non-SAPS conditions.

`Verification.lean` proves all three qualification projections and rejects an unqualified officer for both arrest and assistance routes. The same-person correspondence is an explicit evidence input; the model does not infer CPA qualification from the arrest facts. No general CPA formalisation is undertaken.

**DVA anchors:** s 1(1) “peace officer”; s 3(1)–(3). **Checklist:** A5. **Boundary:** these are the identified s 3 uses only; other peace-officer occurrences and CPA effective-version currency remain open. Exact-head CI passed in run 51037319113 for corrected commit `477a4bde49641df934e74ec792cfab76c4f1e171`.

## Section 9 clerk definition-use links — 22 December 2026

The section 1 “clerk of the court” definition is now linked to both s 9 clerk duties.

For s 9(2), the amended custody facts distinguish the court's direction that the clerk refer the evidentiary record from the clerk's actual referral to the station commander. Section9CustodyClerkDefinitionLink requires the section 1 appointed-clerk or appointed-assistant-clerk qualification for the clerk performing that referral, and only on the paragraph (a) weapon branch. The other-weapon custody regime is not subjected to this referral qualification.

For s 9(4)(a), Section9FinalOrderClerkDefinitionLink ties the notification actor to the section 1 qualification when a final protection order has issued. The s 9(4) duty predicate separately requires notification as soon as reasonably possible and in the prescribed manner.

Verification covers the unappointed-person rejection, assistant-clerk alternative, weapon-class boundary, prescribed-manner failure and absence of a final-order trigger. The source and commencement are already established by the s 9 exact collation: Act 14 of 2021 s 15, GG 45824, printed pp. 50–52; commencement 14 April 2023.

**DVA anchors:** s 1(1) “clerk of the court”; s 9(2), s 9(4)(a). **Checklist:** A5. **Boundary:** no Firearms Control Act s 102 model or Magistrates' Courts Act appointment model is introduced; both remain external evidence inputs. Exact-head Lean CI passed in run 51038885052 for code commit 8ede00ef3653f2b9d4fdc83c1c3578dbce841fd0. A5 remains partial pending the wider definition-use audit and version reconciliation.


## Section 8(3) clerk definition-use link — 22 December 2026

Section8ReplacementWarrantClerkDefinitionLink connects the s 8(3) further-warrant issuer to the section 1 definition of “clerk of the court”. It activates only where the complainant files the prescribed affidavit stating that the warrant is required for protection and the existing warrant has been executed and cancelled, or lost or destroyed. The model preserves the appointed assistant-clerk alternative. Verification rejects an unappointed issuer and confirms the no-affidavit boundary.

**Source boundary:** s 8(3) is retained by Act 14 of 2021 s 14; see source/section-8-exact-gazette-collation.md for the section-level amendment operation and commencement. No Magistrates' Courts Act appointment rules are formalised. Exact-head CI passed in run 51039456107 for code commit 3dfefb00904531092db38c6a732a2645361632c5. A5 remains partial.


## Section 18A(3) / R.3282 directive 9 clerk-use link — 22 December 2026

The DVA s 1 “clerk of the court” definition is now consumed by the clerk-specific disciplinary route in R.3282 directive 9(1)–(2), implementing DVA s 18A(3). `R3282ClerkDisciplinaryDefinitionLink` ties the qualified person to the same actor represented in the directive 9 disciplinary facts. The link is conditional on the selected role being `.clerkOfCourt`; the distinct court-manager, office-manager and supervisor roles do not inherit the clerk qualification. Verification rejects an unappointed clerk, preserves the appointed assistant-clerk route and checks the non-clerk boundary.

The instrument source record identifies directive 9(1)–(2) and the statutory disciplinary framework. This model does not decide the adequacy or lawfulness of an individual disciplinary outcome, nor does it formalise the Public Service Regulations or Resolution 2 of 1999. R.3282's separate s 18A(2) pre-effect parliamentary-submission evidence remains unresolved (U-015).


## Section 18A(1) Director-General issuer link — 22 December 2026

`R3282IssuerDefinitionLink` now connects the section 18A(1) Director-General issuer in the R.3282 instrument-status facts to the section 1 definition of “Director-General” (the Director-General: Justice and Constitutional Development). The same-office-holder correspondence is an explicit evidence input; the linked predicate requires `IsDvaDirectorGeneral` whenever issuance by that office-holder is asserted. A negative regression rejects a non-holder. This does not establish historical incumbency or cure the separate s 18A(2) prior-parliamentary-submission evidence gap.


## Section 1 Minister definition → section 2A(1) issuer — 22 December 2026

`MinisterQualification` / `IsDvaMinister` is now consumed by `Section2AMinisterialDesignationDefinitionLink` in `DomesticViolence/WholeAct.lean`. The link represents the s 2A(1) designation issuer as the Cabinet member responsible for administration of justice, ties that office-holder to the effective-dated ministerial responsibility history (`ministerResponsibleOn`), and requires a Gazette notice on or after the 14 April 2023 commencement of s 2A. Same-Minister identity is explicit. This is an actor-definition link, not evidence that a particular notice was issued. Exact-head Lean CI passed in [run 51043351530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51043351530) for code commit `f65b8c4600791b33176727c8120deab721062064`.
## Section 6(6)(a) final-order forwarding link — 22 December 2026

The section 1 “clerk of the court” qualification is now connected to the clerk's duty under s 6(6)(a) to forward certified copies of the final protection order and original warrant immediately to the police station chosen by the complainant. Section6ClerkForwardingDefinitionLink in DomesticViolence/WholeAct.lean ties the qualified clerk record to the section 6 final-order administration facts and expressly records that the same qualified clerk performs the forwarding. The link is activated only when a final order has issued.

This duty is kept distinct from service of the original order on the respondent and service of the certified copy and warrant on the complainant. The link does not extend to s 6(6)(b)'s integrated-repository capture duties, and does not imply that s 6A has commenced. Positive projection and negative unqualified-clerk regressions are recorded in Verification.lean.


## Section 10(3) conditional clerk-use boundary — 23 December 2026

The Whole-Act clerk-definition wrapper now follows the statutory trigger: the section 1 clerk qualification is required only when the court has varied or set aside the order and the section 10(3) notice duty is active. The no-outcome branch remains compliant without fictional clerk appointment or notification evidence. Verification rejects an unqualified clerk on the triggered branch even where both prescribed notices are asserted. This is a targeted actor-use correction; it does not close the Act-wide clerk-use inventory or the broader A5 definition-use reconciliation. Exact-head CI pending.


## Section 6(6)(a) conditional clerk-use boundary — 23 December 2026

The section 6(6)(a) forwarding link now activates clerk qualification and same-clerk attribution only after a final protection order has issued. The no-final-order case does not require fictional clerk appointment or forwarding evidence; the triggered branch retains the mandatory immediate-forwarding duty and statutory qualification. Exact-head CI pending. This is a bounded trigger correction, not completion of the Act-wide clerk-use inventory.


**Verification update — 23 December 2026:** exact-head Lean CI [51264143412](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51264143412) passed on code head `58d281f2f2c3b2fedbd4b8b16effc9597d7a8fa8`, including the full build and executable model inventory. This verifies the section 6(6)(a) and section 10(3) trigger-boundary changes and regressions. The wider definition-use inventory remains partial.

## Section 7(2)(a)(ii) peace-officer accompaniment condition — 23 December 2026

The section 1 peace-officer qualification is now connected to the actor named by a court's discretionary personal-property accompaniment condition under s 7(2)(a)(ii). `Section7PeaceOfficerAccompanimentFacts` preserves the reasonable-necessity threshold, specified place and personal-property-collection purpose. `Section7PeaceOfficerDefinitionLink` requires `IsDvaPeaceOfficer` and matching identity only when the court imposes the condition. The no-condition route remains valid without a fictional officer qualification.

The statutory text and effective interval are already established by `source/section-7-exact-gazette-collation.md`: Act 14 of 2021 s 13(a), effective 14 April 2023. Positive, unqualified-actor, identity-mismatch, incomplete-condition and no-condition regressions pass exact-head Lean CI in [run 51324490475](https://github.com/zharia/legal-za-domestic-violence-act).

This is an actor-definition link only. It does not model whether an officer later attended or performed the accompaniment. The s 18B(2)(d)–(e) directive-subject use remains bounded by the unavailable directive text and is not inferred from this link.

## Section 5(1A)(b) designated social-worker consumer — 23 December 2026

The section 1 “social worker” definition is now connected to the person selected for the s 5(1A)(b) designated investigation. The link requires registration under Social Service Professions Act s 17 and separately preserves the designation under Children's Act s 47. The qualification and designation must refer to the same selected person. The court's investigation power remains discretionary; the no-order route does not require fictional registration/designation evidence. Exact-head Lean CI passed in [run 51325640047](https://github.com/zharia/legal-za-domestic-violence-act).

The s 2A/s 2B social-worker and SAPS-member recipient routes are now linked through `ReportRecipientDefinitionLink`; they remain separate from this s 5 designated-investigation actor link.

## Sections 2A and 2B report-recipient qualifications — 23 December 2026

The recipient stages are distinct. Section 2A(2)(a)(ii) and section 2B(2)(c) use an individual social worker or SAPS member, linked through `ReportRecipientDefinitionLink` to the matching section 1 qualification and identity. Section 2B(1) permits an initial report to a social worker or the SAPS institution; `Section2BInitialRecipientDefinitionLinked` qualifies only the individual social-worker branch and does not misclassify the institution as a member. The initial and prescribed-submission recipients need not be the same person. Exact-head CI passed in [run 51331990804](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51331990804).

The identity token is a formal correlation input, not authentication. Actual registration, SAPS membership and recipient identity evidence remain external.

## Section 8(6) SAPS-member warrant recipient — 23 December 2026

The section 1 SAPS-member qualification is now linked to the member who receives the warrant under s 8(4)(a) and performs the s 8(6) information duty. `Section8SAPSMemberDefinitionLink` requires `IsDvaSAPSMember` and same-identity correspondence on the handover facts. It activates on handover, independently of whether a simultaneous charge is applicable; no-handover cases do not force an actor qualification. Exact-head CI passed in [run 51328278670](https://github.com/zharia/legal-za-domestic-violence-act).

The s 8(4) arrest/notice actor, s 8(5) harm-assessment actor and s 9 seizure actor remain separate A5 uses; this increment does not close them.

## Sections 9(3)(b)(i) and 19(1) Minister actor links — 23 December 2026

The section 1 Minister qualification is connected to the s 9(3)(b)(i) R.3283 weapon-value determination and the s 19(1) regulation-maker. Both links require the same-person identity and the portfolio responsible on the relevant date. Section 9 also requires Gazette publication and the exact R200 determination; section 19(1) activates only when the discretionary regulation-making power is exercised. Explicit positive and negative regressions passed exact-head CI in [run 51329373385](https://github.com/zharia/legal-za-domestic-violence-act).

The s 5B(9) tariff-notice actor link is present in the separate B8 model and is not extended by this A5 increment. Section 9's SAPS-member seizure actor and s 19(2)'s parliamentary/finance conditions remain separate.


## Section 9(1) SAPS-member seizure actor — 23 December 2026

`Section9SAPSMemberDefinitionLink` in `DomesticViolence/ProtectionOrders.lean` connects the member ordered to seize a weapon to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the same identity as the member recorded on the seizure-order facts. The link activates only when the order is made; the mandatory seizure trigger and employment-possession override remain unchanged.

Verification rejects an unqualified person, mismatched identity and missing identity, and preserves the no-order boundary. Exact-head Lean CI passed in [run 51330103939](https://github.com/zharia/legal-za-domestic-violence-act) for code head `49f5f2fe73b40e25e5ed991f8a5ae2be87cbc134`.

The South African Police Service Act s 1 qualification and actual identity remain evidenced inputs. This closes only the s 9(1) seizure-actor link; other SAPS-member uses remain separate.


## Sections 8(4)–(5) and 4A(6)–(7) — SAPS-member actor qualification — 23 December 2026

- `Section8BreachSAPSMemberDefinitionLink` in `ProtectionOrders.lean` connects the member performing the breach assessment and arrest/notice response to `SAPSMemberQualification` / `IsDvaSAPSMember` and the same identity. It activates when the prescribed breach affidavit is presented and preserves the mutually exclusive statutory outcomes.
- `Section4ASAPSMemberDefinitionLink` in `Application.lean` connects the member assigned to monitoring terms to the same qualification and identity, while preserving station-command and monitoring/force conditions.

Exact-head Lean CI passed in [run 51332388061](https://github.com/zharia/legal-za-domestic-violence-act) and [run 51332682491](https://github.com/zharia/legal-za-domestic-violence-act).

Identity tokens are model correlations, not proof of actual membership or assignment. The SAPS Act qualification remains an external evidence input.


## Sheriff definition — interim and final order service consumers (27 December 2026)

The s 1 sheriff definition also feeds two service provisions outside s 13. In s 5(3)(a)(iii), the interim-order packet may be served by the clerk, sheriff or court-identified peace officer. Section5InterimServiceDefinitionLink consumes DvaServiceActorDefinitionLink for that exact respondent-service event. In s 6(5)(b), the final order and warrant are served on the complainant by the clerk, sheriff or court-identified peace officer; Section6FinalOrderServiceDefinitionLink carries separate actor-qualification links for respondent and complainant service events. In both, a sheriff selection requires IsDvaSheriff; the other actor branches remain independently qualified. Section13SheriffDefinitionLink continues to cover the general service rule in s 13(1)(a).

The exact text-use inventory is corrected to s 5(3)(a)(iii), s 6(5)(b) and s 13(1)(a). No new external Sheriffs Act rules are formalised; the appointment evidence remains an explicit input to the DVA definition predicate.
