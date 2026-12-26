# Regulation 23 — final protection order and Regulation 32 service joins

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed pp. 279–280, regulation 23.  
**Related rules:** Regulation 32(1), (2)(a)(i), (7)–(12).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Verified code head:** `8a79f70154c47bb820dfa40a96b587d7f9feb1c7`; exact-head full CI [51587755270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51587755270) passed.

## 1. Form 29/Form 30 selection

The model now distinguishes the two mutually exclusive prescribed final-order forms:

- **Form 29** is required where an interim protection order was issued, unless the final order is issued through the Criminal Procedure Act s 60(12) route.
- **Form 30** is required where no interim protection order was issued, or where the order is issued under CPA s 60(12).

The predicate requires the correct form and rejects the alternative form for that route. Regressions cover the ordinary interim-order route, no-interim-order route and CPA s 60(12) route, plus incorrect-form selection in both directions.

## 2. Criminal-court route

Where the order is issued under CPA s 60(12), the model requires both:
- the clerk dealing with the protection order to deal with the criminal-court order as if it were issued under the DVA; and
- the clerk of the criminal court to submit the criminal proceedings record to the protection-order clerk.

Negative regressions independently reject missing record transfer and failure to treat the order as a DVA order.

## 3. Separate Regulation 32 service events

The final order's two service bundles are not collapsed.

### Respondent
The original final protection order is served by hand. The service actor is:
- clerk, sheriff or peace officer where the respondent was not present at court (the Regulation 32(1) special hand-service route); or
- the clerk of the court where the respondent was present (Regulation 32(2)(a)(i) default clerk route).

The service return must satisfy Regulation 32 return content and deadline requirements. The intended respondent, final-order identity, case reference, service event and return are linked. If the actual person served differs, the return must record that distinction and the relationship to the intended respondent.

### Complainant
The certified copy of the final order and the original warrant of arrest are served together on the complainant in a separate hand-service event. The clerk is the service actor. The return, service mode, order, warrant, case and complainant identities are linked; a substituted recipient is rejected.

Both service joins consume Regulation 32 return, electronic-proof, non-service and amended-document semantics where applicable. The successful-service path requires a hand-service return filed as soon as possible and within 24 hours. The statutory reference in Regulation 23(3) to Regulation 32(1) or (2)(a)(i) is preserved; electronic service is not substituted for this particular service route.

## 4. Textual discrepancy retained

Regulation 23(3)(a) expressly requires the **original** final protection order to be served on the respondent. Regulation 32(2)(a)(i) states the general clerk-service method as handing over a **certified copy**. The respondent-service join models Regulation 23's express original-order requirement and the Regulation 32 actor/return conditions, but deliberately does not impose the generic certified-copy predicate on that same respondent instrument. The discrepancy is preserved for independent South African legal interpretation; no text is silently rewritten.

The complainant branch is different: Regulation 23(3)(b) expressly requires a certified copy of the final order and the original warrant, so the ordinary certified-copy control is retained there.

## 5. Verification history

The following intermediate exact-head runs exposed genuine modelling/test defects and were corrected:
- [51586067075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51586067075): an incorrect theorem projection.
- [51586399889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51586399889): regressions were placed before the shared Regulation 11/32 fixture declarations.
- [51586828462](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51586828462): the form-branch proofs attempted to decide arbitrary Prop-valued fields without unfolding the concrete fixtures.
- [51587421671](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51587421671): existing Regulation 23 fixtures had not been extended with the criminal-court-treatment field.

The corrected code passed exact-head full CI [51587755270](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51587755270) against `8a79f70154c47bb820dfa40a96b587d7f9feb1c7`, including the Lean build, proof-hole checks and executable model inventory.

## 6. Remaining limitations and next work

- The Form 40/Form 41/Form 42 alternative-service path is now modelled for both the respondent original-order bundle and the complainant certified-order-plus-original-warrant bundle. Documentary provenance for these artifacts is being formalised; no actual alternative-service execution is asserted.
- No actual court service record or operational system behaviour is proved.
- The original-order/certified-copy wording issue remains open for legal review.
- Regulations 24–31 and the complete Regulations 1–37 source-unit and legal-effect reconciliation remain open.

**Next:** complete the Regulation 23 non-service/alternative-service branch, then join Regulation 24 Form 31/Form 32 notices and each party's service/return/capture to Regulation 32.


## 7. Regulation 23 non-service and alternative-service branch

The model now also includes an identity-linked unsuccessful-service path for the two Regulation 23 bundles. It requires a hand-service attempt, a Form 40-compliant non-service return stating the reason and attempts, inability to serve by any permitted means, immediate clerk notification to the person requiring service, a Form 41 request, the service requester's positive likelihood assessment, and the court's Form 42 authorisation. It links the original final-order/case/recipient, non-service return, service requester, Form 41 request and Form 42 order identities.

Regressions cover valid respondent and complainant alternative-service routes, a substituted Form 41 request identity, a substituted service-requester identity and missing Form 42 correspondence. The alternative-service model represents the request and authorisation path; it does not assert that the alternative method was subsequently carried out successfully.

Exact-head full CI [51588656367](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51588656367) passed against code head `37861e4b724ae1d77779ad60ce152a335510b9ee`, including the Lean build, proof-hole checks and executable model inventory.


## 8. Complainant alternative-service branch and warrant identity — 26 December 2026

The previously missing complainant-specific alternative-service scenario is now represented. The complainant branch uses the distinct Regulation 23(3)(b) bundle: initial service by the clerk, no special hand-service actor, certified final-order copy and original warrant, with the complainant as intended recipient. The respondent branch remains the original-final-order route and carries no warrant identity in the alternative request.

The identity link now uses an optional warrant identity: it must be absent for the respondent bundle and present, positive and identical across the warrant record and alternative-service request for the complainant bundle. Positive and negative regressions cover both branches, wrong initial actor, substituted warrant identity and omission of the complainant warrant link. The original/certified-copy wording discrepancy for the respondent remains open for legal review.

The new source-evidence record links distinct Form 40, Form 41, Form 42 and requester-notification document/artifact identities to their court or case records, together with final order, case, intended recipient, requester, service event, request and order identities. It also conditionally links the warrant for the complainant bundle. Positive fixtures cover both bundles; negative regressions reject a substituted warrant and missing Form 42 authenticity assessment. Exact-head CI pending.


### Conditional warrant source-artifact provenance — 26 December 2026

The complainant alternative-service source packet now requires more than a matching warrant number: it carries the warrant's separate source-document identity and source-artifact identity, each matched to the court record, together with source-origin, authenticity-assessment and artifact-match assertions. These warrant source fields must all be present and positive for the complainant certified-order-plus-original-warrant bundle; all must be absent for the respondent original-order-only bundle. Regressions reject a missing warrant artifact and a substituted court-record artifact identity. Exact-head CI pending.


### Regulation 23 order-form compliance separated from service outcome — 26 December 2026

A substantive modelling conflation has been corrected. The earlier `Regulation23Compliant` predicate combined Form 29/Form 30 and CPA s 60(12) route requirements with completed service to the respondent, complainant and warrant delivery. That complete-case predicate was being reused inside the alternative-service authorisation path, thereby requiring the very successful service outcome that the Form 40 non-service branch says has not yet occurred.

The model now separates `Regulation23OrderAndRouteCompliant` (form selection and conditional criminal-court transfer) from `Regulation23Compliant` (the complete order/route plus all three successful-service outcomes). Successful respondent and complainant service joins require only their own respective service outcomes; the two-party bundle composes both. The alternative-service join and final-order source provenance require order/route compliance but do not assert that service has succeeded. The positive respondent alternative-service fixture now has respondent service false; the complainant alternative-service fixture has complainant order-copy and warrant service false. Both remain valid request/authorisation paths. Exact-head CI pending.


### Verification correction for the Regulation 23 compliance split — 26 December 2026

The first refactor made `Regulation23Compliant` reducible through the new `Regulation23OrderAndRouteCompliant` definition. Existing `decide` regressions explicitly unfolded only the former, so Lean could not synthesize decidability for the opaque intermediate predicate. The model now keeps the complete-case predicate directly reducible, while branch-specific service joins, alternative-service authorisation and final-order source evidence consume the extracted order/route predicate. This preserves the semantic separation without weakening the full-compliance predicate. Failed runs 52002884551, 52002935278, 52003035333 and 52003051629 remain in Actions history. Latest code head `e22990b4be0a9f038ac46e11746e70a7541650dd` has passed the pinned Lean build; executable model inventory is still running in run 52003370481.


### Warrant provenance exclusivity — 26 December 2026

The conditional warrant evidence is now exclusive in both directions: the complainant bundle must provide a complete positive warrant document/artifact provenance packet; the respondent-only bundle must omit the warrant identity and all warrant source/authenticity/artifact assertions. Added a negative regression rejecting phantom warrant provenance on the respondent route. Exact-head CI pending.


### Regulation 23 initial non-service event joined to Form 40 — 26 December 2026

The alternative-service path previously linked a service-event number to a return-event number but did not require the event to carry a coherent Form 40 record for the actual initial hand-service attempt. This gap is now closed with `Regulation23InitialForm40EventEvidence`. It requires positive and matching service/return event identities, final-order document identity, intended-recipient identity, server identity, server/return-filer/authorised-actor continuity, in-person service mode, the applicable hand-service-authority flag, explicit hand-service and non-service declarations, a recorded reason and attempts, and a positive concrete-attempt count. Separate positive fixtures cover the respondent (sheriff/special hand-service route) and complainant (clerk route) bundles. Negative regressions reject a substituted document and a zero concrete-attempt count. The alternative-service source packet also now has distinct Form 40 return-document and artifact identities, joined to the court record and the branch identity link.

The first implementation attempt referenced the later Regulation 32 authority-event predicate before its declaration; CI caught the forward reference. That dependency was removed by introducing a Regulation 23-local evidence structure with the required explicit joins. Failed/intermediate CI runs remain in Actions history. Exact-head verification for the corrected implementation is pending.


### Concrete Form 40 attempt records — 26 December 2026

Refined the Regulation 23-local initial Form 40 evidence from a positive attempt count to a list of concrete attempt records. Each attempt carries its own positive identity, event identity, served-document identity, intended-recipient identity, attempt time, description assertion and outcome/reason assertion. The predicate requires a non-empty list and verifies that every attempt belongs to the same failed service event, final-order document and intended recipient. Respondent and complainant fixtures carry separate attempt records. Regressions reject an empty attempt list and an attempt referring to a different document. This preserves the distinction between a Form 40 declaration and evidence of the attempts it reports. Exact-head CI pending.


### Exact-head verification — 26 December 2026

The Regulation 23 initial Form 40 event model, including concrete per-attempt records and the new negative regressions, passed the pinned Lean build, proof-hole checks and executable model inventory at code head `49fa97f860ee23fe66b4c4181505312e69dff3fe` in [CI run 52007050385](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52007050385). Earlier failed runs during the refinement are retained in Actions history; the forward-reference and incomplete-attempt-record issues were corrected before this accepted head. Subsequent documentation-only updates do not alter the verified Lean code.


### Regulation 23–25 warrant continuity proof maintenance — 26 December 2026

The executable model inventory exposed a proof regression after extracting `Regulation23OrderAndRouteCompliant`: the pre-existing Regulation 23-to-25 warrant continuity fixture unfolded the complete-case predicate but did not unfold the newly named order/route predicate. The underlying Lean modules compiled; the executable inventory failed at the continuity fixture. The proof now explicitly unfolds the extracted predicate. Failed inventory run 52008403210 is retained in Actions history; the corrected exact-head run is 52012222574 (`ce2fb287b3c1ef3367a6646734384dcf165141e1`) and is pending. No green status is claimed until its model-inventory step completes.


### Exact-head CI restored for Regulation 23–25 warrant continuity — 26 December 2026

After the initial proof adjustment left the executable inventory unsatisfied, the continuity fixture was simplified further by using Lean's kernel decision procedure on the fully concrete positive fixture. The exact code head `860660a9610fac79bbff64c519ff0be06818384f` passed the pinned Lean build, proof-hole checks and executable model inventory in [CI run 52012549858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52012549858). A subsequent proof-only simplification to `by decide` is under exact-head verification in run 52012769687; this later head is not yet claimed green.
