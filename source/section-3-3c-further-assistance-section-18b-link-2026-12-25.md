# Section 3(3)(c) — further assistance linked to section 18B directives

**Date:** 25 December 2026  
**Scope:** DVA s 3(3)(c), read with s 18B(1)–(3)  
**Implementation:** `DomesticViolence/WholeAct.lean` — `Section3FurtherAssistanceDirectiveLink` and `Section3FurtherAssistanceDirectiveLinkedCompliant`.

## Semantic distinction

Section 3(3)(c) imposes an event-level duty on the qualifying non-SAPS peace officer to provide further assistance contemplated by s 18B. Section 18B separately establishes the cross-department directive framework and prescribes matters that the directives must address. The existence or completeness of directive content does not prove that a complainant actually received assistance. Conversely, a recorded service event does not establish that the statutory directive framework was duly issued or that its content is complete.

## Formalisation increment

The new cross-section link requires all of the following:

- the existing section 3(3)-to-s 3(1)/(2) officer and incident continuity conditions;
- a compliant section 18B full-directive record, including its issuance, consultation, purpose and operational-content predicates;
- an affirmative event-level record that further s 18B assistance was provided;
- equality between the directive-set correlation token identified for the event and the directive set represented by the full directive record; and
- an explicitly specified s 18B(2)(d) scene-assistance route for a peace officer assisting a complainant.

Projection theorems expose the event-delivery, applicable-directive-set and responder/recipient-route requirements. A negative theorem establishes that the composite link cannot hold if no matching peace-officer/complainant route is specified.

## Boundaries

The correlation token is an internal traceability key, not a statutory formality, proof of actual directive applicability, or authentication of the event record. The event-level proposition remains an asserted fact requiring external evidence; Lean does not establish that a service was actually delivered. The directive model records statutory subject-matter minima, not the detailed service protocols in unavailable final instruments. In particular, the model does not infer that every listed service must be delivered in every incident, nor does it equate a directive's specification of a route with performance of that route.

External final-directive, Gazette, parliamentary-submission and consultation evidence remains open under U-003. National Instruction and operational service standards also remain external dependencies. Independent South African legal review remains required.

## Verification status

The code increment is committed directly to `main`. Exact-head full CI, including Lean build and executable model inventory, is required before acceptance. No successful CI result is claimed in this note.
