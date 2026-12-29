# DVA sections 2A and 2B — active DVA-only recipient definition links

**Date:** 29 December 2026  
**Permitted source:** DVA ss 2A(2)(a)(ii), 2B(1), 2B(2)(c), and s 1 definitions of “social worker” and “member of the South African Police Service”; Act 14 of 2021 s 4 inserted ss 2A and 2B.  
**Status:** bounded recipient-definition increment accepted at exact-head full CI [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989), including full Lean build and executable model inventory. This does not close all s 2A/2B nested units or Stage 1.

## Statutory recipient distinctions

- **s 2A(2)(a)(ii):** the functionary's report is submitted to an individual social worker or an individual SAPS member.
- **s 2B(1):** the initial adult report is made to a social worker or the SAPS institution. The text does not say “a member” at this stage.
- **s 2B(2)(c):** the prescribed submission is to a social worker or a SAPS member.

The two s 2B stages are distinct. The Act does not require the initial recipient and prescribed-submission recipient to be the same person.

## Active DVA-only implementation

`DVAActOnly/Section2BRecipientDefinitionLink.lean` adds:
- `DVASection2AReportRecipientQualifies`: binds the s 2A individual recipient to the DVA social-worker or SAPS-member qualification and the same recipient identity;
- `DVASection2BInitialRecipientQualifies`: models the s 2B(1) social-worker or SAPS-institution alternatives, qualifying the individual social worker but not inventing an individual SAPS member at the institutional stage;
- `DVASection2BSubmissionRecipientQualifies`: binds the s 2B(2)(c) individual social worker or SAPS member to the DVA qualification and identity;
- `DVASection2AReportRecipientDefinitionLinked` and `DVASection2BRecipientDefinitionLinked`: bind recipient evidence to the report/procedure identities and applicable reporting triggers.

The module is imported by `DomesticViolenceActCore.lean`. Core projections expose the s 2A, s 2B initial and s 2B prescribed-submission recipient constraints.

## Regression coverage

- s 2A: valid social-worker and SAPS-member recipient alternatives; reject a recipient route that does not match the report procedure.
- s 2B: valid social-worker and SAPS-institution initial-recipient alternatives, each with a distinct SAPS-member or social-worker prescribed-submission recipient;
- s 2B: valid SAPS-institution initial report with a distinct social-worker prescribed-submission recipient;
- s 2B: reject a purported SAPS member whose DVA qualification input is false.

The identity token is a formal correlation input, not authentication. External professional registration and SAPS membership remain opaque evidence inputs. Prescribed form, manner and external recipient designation rules are not imported. No directive or regulation content is reconstructed.


## Verification update — recipient-definition link accepted

The active recipient-definition module and core projections passed exact-head full CI [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989) at code head `cfa406f7ceb2205de435bfd46cf2f384bc5235a2`. The DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory all passed. The bounded s 2A(2)(a)(ii), s 2B(1) initial-recipient and s 2B(2)(c) prescribed-submission recipient links are accepted. The rest of s 2A/2B semantic/source coverage and reverse traceability remain open.
