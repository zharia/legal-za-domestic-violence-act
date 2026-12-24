# Section 3(3) assistance-to-arrest actor continuity

**Date:** 25 December 2026  
**Scope:** DVA section 3(3), read with section 3(1)–(2)  
**Implementation:** `DomesticViolence/WholeAct.lean` — `Section3AssistanceArrestLink`, `Section3AssistanceArrestLinkedCompliant`; `DomesticViolence/Verification.lean` — positive projection and identity-mismatch regression.

## Statutory relationship

Section 3(3) assigns its additional assistance duties to a peace officer contemplated in subsection (1) or (2), who is not a member of SAPS and responds to the incident. The prior model represented the non-SAPS responding officer, the assistance conditions and the officer's section 1 peace-officer qualification/identity. It did not explicitly join that assistance event to the subsection (1) or (2) arrest-route facts. A standalone assistance record could therefore be model-compliant without demonstrating the statutory actor relationship to either preceding subsection.

## Formalisation increment

`Section3AssistanceArrestLink` now joins the section 3(3) assistance link to the arrest facts. Its compliance predicate requires:
- the existing section 3(3) assistance and peace-officer qualification/identity conditions;
- either the section 3(1) discretionary arrest predicate or section 3(2) mandatory arrest predicate; and
- equality of the peace-officer identity token across the arrest and assistance records.

The two arrest routes remain distinct: the s 3(1) reasonable-suspicion/offence-under-any-law test is not collapsed into the s 3(2) reasonable-grounds-belief/violent-offence test. The new join does not assert that every response produces an arrest; it states the actor relationship required when the section 3(3) assistance duty is represented as arising from a subsection (1) or (2) event.

## Verification

Regression projections establish that a compliant assistance link entails one of the two qualifying arrest routes and that a different officer identity is rejected. These are logical consequences of the model, not proof that an actual arrest, response, qualification or assistance event occurred.

## Limits retained

The Criminal Procedure Act peace-officer qualification remains an external evidenced input. The model does not formalise general CPA arrest powers, arrest execution, custody, bail, use-of-force outside section 3A, or the operational detail of section 18B. Source/commencement assurance and independent South African legal review remain open. The code change is not accepted until exact-head CI, including executable model inventory, passes.
