# Section 1 “child” definition — consumer audit for sections 4 and 5

**Review date:** 24 December 2026  
**Checklist:** A5 cross-section use  
**Definition anchor:** DVA s 1(1), “child”; current typed predicate: `IsChild` in `DomesticViolence/Model.lean` (`ageInYears < 18`), with `IsChildByAge` / `IsChildInCare` in the definition/application model.  
**Source-control boundary:** this is a bounded consumer audit of the current consolidated DVA text and existing model, not a declaration that the imported Children's Act definition or all child-related statutory contexts have been version-verified.

## 1. Section 4(4): independent application capacity

`Section4ChildApplicationCapacityFacts` and `Section4ChildApplicationCapacityAvailable` in `DomesticViolence/Application.lean` already require the child to satisfy the under-18 predicate and allow either personal application or application by another person on the child's behalf. The predicate does not impose parental consent, guardian assistance or a representative's material-interest qualification. This matches the separate statutory capacity route and must not be conflated with the ordinary s 4(1) complainant-status gateway.

**Current assessment:** the bounded s 4(4) capacity and subject-identity link is implemented and exact-head CI-verified. It binds the child whose age grounds the capacity route to the application subject and application-record subject. This does not establish identity continuity to every downstream order/service record; those remain separate consumer tasks where the Act requires them.

## 2. Section 5(1A)(a): Family Advocate investigation

`Section5FamilyAdvocateInvestigationFacts` / `Section5FamilyAdvocateInvestigationPermitted` represent the court's discretionary power where circumstances permit and a child is affected by proceedings. The Mediation in Certain Divorce Matters Act contextual-application condition is represented separately.

**Disposition:** `Section5FamilyAdvocateChildIdentityLink` now binds the affected child to the investigation subject and requires under-18 status only when the court orders the investigation. The route remains discretionary; no order means no age/identity gate is activated.

## 3. Section 5(1A)(b): designated social-worker investigation

`Section5DesignatedSocialWorkerInvestigationFacts` / `Section5DesignatedSocialWorkerInvestigationPermitted` separately represent a child involved in or affected by proceedings, the appearance that the child is in need of care and protection, the court's discretionary direction, Children's Act s 47 designation, and contextual application of that Act. The selected social worker's DVA s 1 qualification is separately identity-linked by `Section5DesignatedSocialWorkerDefinitionLink`.

**Disposition:** `Section5DesignatedSocialWorkerChildIdentityLink` now binds the proceedings child to the care/protection-assessment subject and requires under-18 status only when the court orders the investigation. The “appears” assessment remains separate from age and from a final Children's Act finding.

## 4. Required next implementation

1. Introduce a typed child identity/age evidence record only if it can be consumed without converting the court's evaluative “appears” threshold into an age-only test.
2. Link the same child identity across the relevant proceeding, the s 5(1A)(a) affected-child gateway, and the s 5(1A)(b) involved/affected and care-protection assessment.
3. Keep the two discretionary investigation routes independent; a child may satisfy one route without satisfying the other.
4. Add positive tests for each route, wrong-child identity counterexamples, under-18 boundary tests where age is legally relevant, and a test showing that a court's “appears” assessment is not replaced by a raw age predicate.
5. Reconcile the applicable Children's Act source/version dependency under E2 before claiming full incorporated-definition currency.

## 5. A5 disposition

This audit advances the child-term consumer inventory but does **not** close A5. Section 4(4) has a bounded capacity predicate; s 5(1A)(a) and (b) retain open identity/evidence links. Other child uses across the Act, Regulations, forms and delegated instruments remain subject to the full consumer reconciliation.

## 6. Implementation update — identity and age continuity

The previously identified s 5 identity gaps are now addressed at the formal model boundary:

- `Section5FamilyAdvocateChildIdentityLink` binds the affected child to the investigation subject and requires `IsChild` under an investigation order.
- `Section5DesignatedSocialWorkerChildIdentityLink` binds the proceedings child to the care/protection-assessment subject and requires `IsChild` under an investigation order.
- Both links preserve the conditional nature of the court's power. No investigation order means no identity or age requirement is activated by these wrappers.
- `Section4ChildApplicationSubjectLink` binds the s 4(4) child to the application subject and the child named in the application record. The applicant may still be a different person acting on the child's behalf.

The executable regression suite includes valid age-17 cases, age-18 negatives, wrong-child negatives, both s 4(4) applicant modes and no-order s 5(1A) boundary cases. The implementation record is `source/section-4-5-child-identity-age-continuity-2026-12-24.md`.

**Residual limitation:** age remains a supplied model input, and identity tokens remain correlation values; neither authenticates a real person's age or identity. The designated-worker route still requires E2 verification of the incorporated Children's Act version and s 47 designation regime. U-088 remains open pending exact-head CI and broader consumer review.
