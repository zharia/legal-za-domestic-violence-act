# Section 5 identity continuity and additional-evidence record link

**Date:** 24 December 2026  
**Scope:** DVA 116 of 1998, s 5(1) and s 5(1A)(a)–(b)  
**Code:** `DomesticViolence/InterimOrders.lean`  
**Status:** Implemented; corrected code head `7d08ebf56fcef6b241fd0d6837b6971e9b260b00`; exact-head CI pending.

The first evidence-record code run [51660755975](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51660755975) stopped at the repository proof-hole scan because the no-evidence proof used the prohibited `by assumption` shorthand. This was not a Lean compiler failure. The first correction removed the prohibited shorthand but CI run [51660869241](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51660869241) then exposed an invalid inference in the no-evidence theorem: absence of additional evidence does not establish that the court considered the application promptly. The theorem was strengthened to require the existing `Section5ConsiderationCompliant` proposition explicitly and proves only conditional non-activation of the evidence-identity link. Latest corrected code head: `6766945f09b47af0b2567efd95e9b2ce16aff143`. This head still requires full exact-head CI.

## 1. Section 5(1): additional evidence item to record

`Section5AdditionalEvidenceRecordLink` wraps the existing `Section5ConsiderationFacts` and carries separate identity tokens for the received evidence item and the record item. If additional evidence is received, the model requires those identities to match. The existing s 5(1) condition that received additional evidence forms part of the record is preserved.

The model deliberately does not treat record inclusion as authentication, admissibility, proof of truth, judicial weight or a final finding. Nor does it require a supporting affidavit as a universal precondition: the enacted provision permits additional evidence, including oral evidence or affidavit, subject to the record requirement.

Proofs:
- `section5_additional_evidence_record_requires_same_item`
- `section5_additional_evidence_record_rejects_wrong_item`
- `section5_no_additional_evidence_does_not_activate_record_link`

## 2. Section 5(1A)(a): Family Advocate child identity

`Section5FamilyAdvocateChildIdentityLink` links the child affected by the proceedings to the child whose welfare is investigated. Identity equality is conditional on the court ordering the investigation. The original discretionary route remains intact, including “where circumstances permit” and the contextual Mediation in Certain Divorce Matters Act requirement.

Proofs:
- `section5_family_advocate_requires_same_child`
- `section5_family_advocate_rejects_wrong_child`
- `section5_family_advocate_no_order_does_not_activate_child_link`

## 3. Section 5(1A)(b): designated social-worker child identity

`Section5DesignatedSocialWorkerChildIdentityLink` links the child involved in or affected by the proceedings to the child to whom the court's care-and-protection appearance relates. Equality is conditional on the court ordering this investigation. The model does not convert “it appears ... in need of care and protection” into a final Children’s Act finding. The separate designated-worker and DVA social-worker qualification gates remain unchanged.

Proofs:
- `section5_designated_social_worker_requires_same_child`
- `section5_designated_social_worker_rejects_wrong_child`
- `section5_designated_social_worker_no_order_does_not_activate_child_link`

## 4. Design boundaries

- The Family Advocate and designated-social-worker routes remain distinct.
- Court discretion is preserved; no investigation order means no identity-link requirement.
- Identity tokens correlate formal model objects; they do not authenticate a real child, worker, document or court record.
- Receipt/record inclusion is not conflated with authenticity, admissibility, evidential weight or merits.
- The existing facts structures and downstream consumers were not changed.

## 5. Remaining work

- Exact-head Lean workflow, including executable model inventory, must pass before this batch is accepted.
- Add explicit executable regression fixtures if the repository's verification structure supports them.
- U-087 remains open for further source-grounded provenance stages and judicial assessment.
- U-088 remains open for the Children’s Act s 47/effective-version audit and broader child-identity consumer coverage.
- A1/A3, B1/B2 and independent legal review remain open.
