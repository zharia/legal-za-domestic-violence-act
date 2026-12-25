# Section 3(3)(c) — further assistance linked to section 18B directives

**Date:** 25 December 2026  
**Scope:** DVA s 3(3)(c), read with s 18B(1)–(3)  
**Implementation:** `DomesticViolence/DepartmentalDirectives.lean` — `Section3FurtherAssistanceDirectiveLink` and `Section3FurtherAssistanceDirectiveLinkedCompliant`.

## Semantic distinction

Section 3(3)(c) imposes an event-level duty on the qualifying non-SAPS peace officer to provide further assistance contemplated by s 18B. Section 18B separately establishes the cross-department directive framework and prescribes matters that the directives must address. The existence or completeness of directive content does not prove that a complainant actually received assistance. Conversely, a recorded service event does not establish that the statutory directive framework was duly issued or that its content is complete.

## Formalisation increment

The new cross-section link requires all of the following:

- the existing section 3(3)-to-s 3(1)/(2) officer and incident continuity conditions;
- a compliant section 18B full-directive record, including its issuance, consultation, purpose and operational-content predicates;
- an affirmative event-level record that further s 18B assistance was provided;
- equality between the directive-set correlation token identified for the event and the directive set represented by the full directive record; and
- an explicitly specified s 18B(2)(d) peace-officer route matching the recipient recorded for the event (complainant or affected child), with the event's officer and incident identities joined to the s 3 assistance record.

Projection theorems expose event delivery, officer/incident continuity, applicable-directive-set identity and the responder/recipient route. Verification fixtures now exercise both complainant and affected-child recipients, and negative cases for undelivered assistance, mismatched officer, mismatched incident and mismatched directive-set identity.

## Boundaries

The correlation token is an internal traceability key, not a statutory formality, proof of actual directive applicability, or authentication of the event record. The event-level proposition remains an asserted fact requiring external evidence; Lean does not establish that a service was actually delivered. The directive model records statutory subject-matter minima, not the detailed service protocols in unavailable final instruments. In particular, the model does not infer that every listed service must be delivered in every incident, nor does it equate a directive's specification of a route with performance of that route.

External final-directive, Gazette, parliamentary-submission and consultation evidence remains open under U-003. National Instruction and operational service standards also remain external dependencies. Independent South African legal review remains required.

## Verification status

The base bridge implementation commit `e06607deee1d4a90bab56bd2a5cb3286e82d8e44` passed exact-head full CI [51776486409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51776486409), including Lean build and executable model inventory. Subsequent verification attempts exposed proof-fixture and CI proof-hole-guard issues; these were corrected. The current recipient-bound implementation and regression suite are on `main` at `c478a4ff303ca305da92dc1c7a9a901c995079c9`. Exact-head full CI [51789088439](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51789088439) passed for code head `bcb0c16f2a27cc20b161b824067baf05cf4dc7a1`, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory.
