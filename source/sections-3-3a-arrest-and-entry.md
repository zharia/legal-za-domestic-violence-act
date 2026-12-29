# Sections 3 and 3A — source and formalisation record

**Review date:** 19 December 2026  
**Source:** official Justice Department consolidation of the Domestic Violence Act 116 of 1998, updated to GG 48419 (14 April 2023), read with sections 5 and 6 of the Domestic Violence Amendment Act 14 of 2021. These sections were substituted/inserted and commenced on 14 April 2023.

- Consolidated Act: https://www.justice.gov.za/legislation/acts/1998-116.pdf
- Amendment Act 14 of 2021: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Official Government source page: https://www.gov.za/documents/domestic-violence-act

## Section 3 — arrest and assistance

Section 3(1) is a discretionary warrantless arrest power. A peace officer must attend the scene of a domestic-violence incident and reasonably suspect that the respondent committed an act of domestic violence constituting an offence under any law. The subsection does **not** add the separate express requirement that the respondent be at the scene.

Section 3(2) is a mandatory warrantless arrest duty. It expressly concerns a respondent at the scene and requires reasonable grounds to believe that the respondent committed an act of domestic violence constituting an offence containing an element of violence against a complainant. The reasonable-suspicion/discretionary route and reasonable-belief/mandatory route are not collapsed.

Under section 3(3), the additional assistance duties attach to a peace officer contemplated in subsection (1) or (2) who is not an SAPS member and who responds to the incident:
- arrange medical attention where necessary;
- where a protection order has not been issued against the respondent, or where there is no pending application for a protection order against that respondent, provide the prescribed accessible-shelter/public-health-establishment list;
- if reasonably possible, hand the prescribed notice in the complainant's chosen official language and, if reasonably possible, explain it, including remedies and the right to lay a criminal complaint where applicable;
- provide further assistance contemplated by section 18B.

The conditional "where necessary" and "if reasonably possible" qualifications are represented as implications rather than unconditional duties. The section 18B further-assistance requirement remains mandatory in the model, while its operational detail depends on the still-unverified departmental directives.

## Section 3A — entry of private residence to obtain evidence

The power is limited to an SAPS member who:
1. receives a report that an offence containing an element of physical violence was allegedly committed during a domestic-violence incident;
2. reasonably suspects that a person who may furnish information about that alleged offence is in a private residence; and
3. enters without a warrant for the purpose of interrogating that person and obtaining a statement.

The member must audibly demand admission and notify the purpose of entry. If the occupier does not admit the member, force may be used only to the extent reasonably necessary to overcome resistance. This is a limited evidence-gathering power; the model does not treat it as a general search power or as authority to enter for unrelated purposes.

## Lean mapping

- `DomesticViolence/ArrestAndEntry.lean`: section 3(1) and (2) separate arrest predicates; section 3(3) non-SAPS assistance conditions; section 3A entry preconditions, mandatory announcement and constrained force.
- `DomesticViolence/Verification.lean`: regression projections for the distinct arrest thresholds, conditional medical assistance, section 3A trigger, announcement and force constraint.
- `DomesticViolence.lean`: aggregate import.

## Known limits

This is a formalisation of the cited statutory core, not the full operational law of arrest. It does not model Criminal Procedure Act arrest grounds generally, arrest execution, custody, rights on arrest, release/bail, use-of-force standards outside section 3A, evidentiary admissibility, statement voluntariness, SAPS standing orders or the full section 18B service protocols. National Instruction 7/1999 and relevant cross-statute interfaces remain separate outstanding work. No conclusion about the lawfulness of an actual arrest or entry follows without findings on the facts and applicable law.


## Section 1 SAPS-member definition-use link — section 3A(1) — 23 December 2026

The section 3A(1) entry actor is connected to the section 1 definition through `Section3ASAPSMemberDefinitionLink` in `DomesticViolence/ArrestAndEntry.lean`. `Section3AEntryFacts` carries the member identity; the linked predicate requires `SAPSMemberQualification` / `IsDvaSAPSMember`, the same identity, the physical-violence report gateway, reasonable suspicion that an information-holder is in a private residence, the interrogation/statement purpose and the mandatory audible demand/notice procedure.

Regressions reject an unqualified actor, identity mismatch, missing identity and a non-SAPS actor. Exact-head CI passed in [run 51331689330](https://github.com/zharia/legal-za-domestic-violence-act) for code head `46a7b0bd51a46b568d62afdca547587f3ff6dd00`.

The link does not make s 3A a general search power, nor does it establish actual SAPS membership or identity. Force remains governed by the existing refusal, resistance and necessity conditions.


## Section 1 peace-officer definition-use link — sections 3(1)–(3) — 23 December 2026

Sections 3(1)–(2) now use `Section3PeaceOfficerArrestDefinitionLink` in `DomesticViolence/ArrestAndEntry.lean` to connect the officer exercising either warrantless-arrest route to `PeaceOfficerQualification` / `IsDvaPeaceOfficer` and the same identity recorded on the arrest facts. The link is conditional on an arrest route being exercised and preserves the discretionary/mandatory threshold distinction.

Section 3(3) was already linked through `Section3AssistanceDefinitionLink` in `DomesticViolence/WholeAct.lean`, including same-identity and mismatch theorems for the responding non-SAPS peace officer. A duplicate implementation was removed after CI exposed the existing theorem; the generic link is retained.

Exact-head Lean CI passed in [run 51333904162](https://github.com/zharia/legal-za-domestic-violence-act) for code head `5affaca961b210cb5938b74fcd13d00aae0cf507`. The Criminal Procedure Act qualification remains an external evidence input.

## Active DVA-only implementation reconciliation — 29 December 2026

The active build now includes `DVAActOnly.Section3ArrestAssistance`, imported by `DomesticViolenceActCore`. This supersedes the legacy `DomesticViolence/ArrestAndEntry.lean` references for active-build purposes. The new module models s 3(1) discretionary arrest and s 3(2) mandatory arrest as distinct routes, binding the relevant suspicion/belief to the same peace officer, respondent and act. It preserves the different thresholds: s 3(1) does not add respondent-at-scene as a condition; s 3(2) requires the respondent at the scene and an offence containing an element of violence against the complainant.

The active s 3(3) model binds the assistance record to the same incident and peace officer, requires a non-SAPS peace officer, makes medical arrangements conditional on necessity, preserves the exact disjunction in paragraph (b) (no issued order **or** no pending application), requires the prescribed list contents, and conditions notice handover/explanation on reasonable possibility. The further s 18B assistance assertion is now joined by `DVAActOnly.Section3Section18BAssistanceLink` to the s 18B(2)(d) scene-assistance topic. The link binds the same incident and complainant and restricts the assistance actor to the same peace officer or assisting SAPS member represented by the s 3(3) facts. Wrong-incident and wrong-complainant negative theorems are included. Section 3A remains in the active `DVAActOnly.Section3APrivateResidenceEntry` module.

**Exact-head verification:** full CI [52487354538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52487354538) passed at code head `8edc4e7d6e6abba6d9ef6a71fee5dcf379f06ffc`, including the executable model inventory and the active core import.

## Section 3(3) / section 18B(2)(d) event-level assistance link — 29 December 2026

Added `DVAActOnly/Section3Section18BAssistanceLink.lean` and imported it into `DomesticViolenceActCore`. The link composes the s 3(3) further-assistance condition with the s 18B(2)(d) required scene-assistance topic, binds the same incident and complainant, and constrains the actor to the same peace officer or assisting SAPS member. Negative theorems reject a different incident and a different complainant. Directive content remains opaque.

Exact-head full CI [52500967554](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52500967554) passed at code head `90c5f7aaf30cea4cccce7c7123a2fb56e449d932`, including the full Lean build and executable model inventory.

## Section 3(3) assisting SAPS member distinction — 29 December 2026

The earlier active structure used a single `memberOfSAPSFact` to establish that the responding peace officer was not a SAPS member, but did not separately represent the SAPS member whose assistance the provision requires. Added `assistingMemberOfSAPSFact`, requiring DVA section 1 qualification and an identity distinct from the peace officer. The s 18B(2)(d) further-assistance link now allows the same peace officer or this distinct assisting SAPS member as the actor.

Exact-head full CI [52502209978](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52502209978) passed at code head `fc8ee13530ab174c76d494fbbc96be4cfe1eee97`.
