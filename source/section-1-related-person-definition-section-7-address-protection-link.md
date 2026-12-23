# Section 1 "related person" definition → section 7(5) address-protection consumer

**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchors:** s 1(1), "related person"; s 7(5)(a)–(c), substituted by Act 14 of 2021 s 13(c), GG 45824, printed p. 48.  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023.  
**Primary source record:** `source/section-7-exact-gazette-collation.md`, subsection 2.3, read with `source/section-1-related-person-definition-audit.md`.

## Statutory connection

Section 7(5)(a) requires omission of the physical, home, study and work addresses and contact details of the complainant **or related person** to whom the order relates, subject to the nature-of-order necessity exception. Paragraph (b) permits directions protecting either person against dangerous disclosure. Paragraph (c) imposes the child-address non-disclosure rule where the complainant or related person is a child.

The definition of "related person" has three alternatives: family membership, household membership, or a close relationship determined by the court with regard to the statutory criteria. The third route does not import the shared/former-shared-residence requirement that belongs to the distinct close-relationship route in the definition of "domestic relationship". The model must not add that requirement.

## Lean consumer link

Added `Section7RelatedPersonAddressProtectionDefinitionLink` and `Section7RelatedPersonAddressProtectionDefinitionLinkedCompliant` in `ProtectionOrders.lean`. The wrapper:
- identifies the complainant and the person whose address is protected;
- when the address subject is asserted to be a related person, requires typed `RelatedPersonDefinitionEvidence` for that exact complainant/person pair and `IsRelatedPersonByStatutoryDefinition`;
- when the address subject is the complainant, requires identity correspondence but does not demand related-person evidence;
- composes with the existing section 7(5) child-definition link and requires its protected-subject identity to match the address subject.

The wrapper leaves the underlying s 7(5)(a) necessity, (b) safety-direction and (c) inquiry/non-disclosure rules intact. Identity equality is a model correlation token, not proof of real-world identity. Family/household facts and court evaluation remain evidence inputs.

## Regressions

The verification suite includes positive family-member, household-member and court-assessed close-relationship routes; a positive related-child case; negative missing evidence, wrong complainant and wrong related person; a positive complainant-address branch without related-person evidence; and a negative complainant branch with mismatched address-subject identity. The close-relationship positive case has no shared-residence field or requirement.

## Boundaries

This is the s 7(5) definition-use connection only. It does not decide whether a person is in fact a family or household member, re-evaluate the court's close-relationship decision, decide whether address inclusion is necessary, determine whether a safety direction is needed, or prove that a children's court inquiry occurred. Other literal uses of "related person" (including ss 8, 9 and 18) remain separately subject to the 52-term cross-section reconciliation. A5 and A1/A2/A3 remain open.

**Status:** verified. Exact-head CI passed in [run 51381773487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51381773487) for code head `c44ec080f12dcfc21c2a6bcf2ee4ea6a97c3b1f9`, including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory.
