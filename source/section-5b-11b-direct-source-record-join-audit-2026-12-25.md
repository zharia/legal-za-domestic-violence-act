# Section 5B(11)(b) direct source-record join audit

**Date:** 25 December 2026  
**Scope:** direct joins from the accepted affidavit identity/provenance link to the existing Act-side and Regulation 20 source records.  
**Status:** source-to-model audit completed; implementation increment remains open.

## Governing distinction

The accepted `Section5BFalseAffidavitDocumentIdentityLink` is a useful document-identity skeleton, but its route contexts are duplicated values. Equality between `contextInAffidavit` and `contextInCourtRecord` proves only that the model's copies agree. It does not prove that either value was extracted from the application, court filing, direction, request, or prescribed form actually used in the proceeding.

This audit therefore treats a direct source join as a typed relationship to an existing record, not as another copy of its identifiers.

## Existing records and joinable fields

### Route: s 5B(3)(b) extension/cancellation affidavit

Existing source-side objects:

- `Section5BProviderApplicationDecisionIdentityLink` in `DomesticViolence/Section5BServiceTiming.lean` carries the service-linked response, application/decision, direction, provider and application identity correlations.
- `Section5BProviderApplicationDecision` in `DomesticViolence/ElectronicCommunications.lean` carries receipt, consideration, decision and prescribed-form/manner outcome facts.

Required direct join:

- Bind the affidavit's route to the same `applicationIdentity` and `directionIdentity` in the decision identity link.
- Bind provider identity to the application provider and decision provider.
- Retain the service-event identity as the event from which the application route derives.
- Do not infer that the decision record authenticates the affidavit or establishes the truth of its statements.

### Route: s 5B(6)(b) challenge affidavit (Form 24)

Existing source-side object:

- `Regulation20ChallengeFilingJoin` and `Regulation20ChallengeFilingIdentityLink` in `DomesticViolence/RegulationSemantics.lean`.

The existing link binds case reference, provider, original removal order, originating Form 23 service-event identity, and challenge identity in the court file. The challenge join also represents the Form 24 filing channel and fourteen-day limit.

Material limitation:

- The Form 24 identity link has no distinct affidavit/document identity field and no deponent identity field.
- It therefore cannot, by itself, establish that the affidavit being assessed under s 5B(11)(b) is the affidavit filed with that Form 24 challenge.
- The next implementation must add or compose a separately typed Form 24 affidavit artifact identity and deponent identity, grounded in the actual form schema/source record. Do not silently equate challenge identity with affidavit identity.

### Route: s 5B(6)(c) additional-evidence affidavit (Forms 25 and 26)

Existing source-side objects:

- `Regulation20AdditionalEvidenceTo32ServiceJoin`
- `Regulation20AdditionalEvidenceIdentityLink`
- `Regulation20AdditionalEvidenceDetails`

These already correlate the original order, challenge, Form 25 request, Form 26 provider affidavit, request/service event, return, capture, court submission, provider and provider-affidavit identity. The Form 26 details also represent the designated deponent/authority and declaration/oath content through the form schema and compliance facts.

Required direct join:

- Bind the s 5B(11)(b) affidavit identity to `providerAffidavitIdentity` and its capture/court-submission identities.
- Bind the route's request identity to `requestIdentity`.
- Bind original order, challenge, provider and service-event identities to the same Form 23/Form 24 lifecycle.
- Bind the deponent identity to the Form 26 designated deponent, and then to the offence actor/provider relationship.
- Preserve the statutory record-inclusion condition for this subsection (6)(c) route.
- Do not require the additional-evidence affidavit for the subsection (6)(b) challenge route unless the court actually requested it.

### Route: s 5B(1)(b) direction-information affidavit

Existing source-side objects include the typed direction gateway and direction/service facts, but the current affidavit context is not yet tied to a first-class direction/application document identity record.

Required direct join:

- Introduce a source-record identity for the s 4 application and the s 5B(1)(b) direction.
- Bind the affidavit's application, direction and provider identities to those records.
- Keep the direction's issue/authority facts distinct from proof of service and from the later provider response.
- Do not treat the presence of a direction model as proof that an authentic direction document exists.

## Proposed implementation shape

Add route-specific source-link constructors in a module that can import both the affidavit provenance model and the Regulation 20 / provider-application source records without creating an import cycle. The resulting proposition should be a disjunction over the four routes, with each branch consuming its actual source record.

The common affidavit identity/deponent/provider/form/oath checks should remain in the existing provenance link. Route-specific source joins should supply the originating transaction identities rather than duplicated context copies.

Negative regressions must reject at least:

1. A valid affidavit identity paired with a different provider application.
2. A Form 24 affidavit substituted from another challenge concerning the same order.
3. A Form 26 affidavit substituted from another additional-evidence request concerning the same challenge.
4. A Form 26 deponent substituted while the provider and request remain correct.
5. A direction-information affidavit attached to another application or direction.
6. Cross-route substitution (for example, a Form 26 artifact offered as the Form 24 challenge affidavit).

Positive regressions must retain all four independent statutory routes, including a valid Form 24 challenge without a Form 25/26 additional-evidence request.

## Verification boundary

No Lean source was changed by this audit. It is not a verified implementation increment and does not close U-028. The accepted baseline remains the s 5B(11)(b) provenance increment at exact-head full CI [51842452736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51842452736), code head `d96542d304e06dbb33669396c04636cbe2984a15`.

The next code increment is the direct source-record join, beginning with the Form 25/Form 26 join because it already exposes explicit request and affidavit artifact identities; then Form 24's missing affidavit/deponent identity; then the s 5B(3)(b) decision and s 5B(1)(b) direction/application source record.

Document identity, record provenance, authenticity, admissibility, and factual falsity remain distinct questions.


## Implementation completion update — 25 December 2026

The four identified s 5B(11)(b) routes now have source joins:

- s 5B(1)(b): `Section5BDirectionInformationAffidavitSourceLinked` joins the affidavit/deponent to the disclosure-infrastructure gateway, prescribed direction/service and section 4 application.
- s 5B(3)(b): `Section5BExtensionCancellationAffidavitSourceLinked` joins the affidavit/deponent to the provider application/decision and service-event identity.
- s 5B(6)(b): `Section5BRemovalOrderChallengeAffidavitSourceLinked` joins Form 24 affidavit/deponent to the Regulation 20 challenge filing and Form 23 service event.
- s 5B(6)(c): `Section5BAdditionalEvidenceAffidavitSourceLinked` joins Form 26 affidavit/deponent to the Form 25 request and Regulation 32 service event.

All four routes have positive and negative cross-model regression examples. Exact-head Lean CI and executable model-inventory verification remain pending. The implementation establishes identity continuity only, not authenticity, truth or admissibility. Next: verify, audit cross-route substitution, then continue the s 5B(11)(d) electronic-message provenance gap.


The final fixture alignment for the s 5B(1)(b) route now makes the affidavit, affidavit-context and court-record context carry the same application, direction, service-event and provider identities as the source bundle. The s 5B(3)(b) application/decision identity record has also been extended to carry affidavit artefact/deponent and service-event copies. The four-route regression suite is in place; exact-head CI remains the acceptance gate.


## Verification result — 25 December 2026

The four route-specific joins described in this audit are verified by exact-head Actions run [51846819425](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51846819425), commit `39f123a8ab7a9b679d8f874cf5195d9a59ce6d5`. Lean build, proof-hole scan and executable model inventory passed. This closes the audit's s 5B(11)(b) direct-source-join increment. It does not close s 5B(11)(d) electronic-message provenance or U-028.


## Cross-route and same-parent substitution regressions — 26 December 2026

Added negative regressions rejecting Form 26 additional-evidence affidavit evidence used as a Form 24 challenge affidavit and vice versa. Added two same-parent substitution cases: a different Form 24 challenge under the same Form 23 order, and a different Form 25 request under the same Form 24 challenge. The source-link tests ensure that a matching parent order or challenge does not collapse the subordinate transaction identities. Code head `e9e7ab7f597d5273616e509aea2fda6007814b18`; exact-head CI pending. These are identity/route-continuity checks, not authenticity or truth findings.


## Form 25/Form 26 documentary provenance — 26 December 2026

Added `Regulation20AdditionalEvidenceSourceEvidence` and `Regulation20AdditionalEvidenceSourceEvidenceLinked` in `RegulationSemantics.lean`. The typed packet has separate source-document and artifact identities for the Form 25 request and Form 26 provider affidavit. Form 25's artifact is linked to the service return and capture; Form 26's artifact is linked to capture and court submission. Both are bound to their court-record identities and to the same removal order, challenge, request, provider, service event and deponent. Source-origin, authenticity-assessment and artifact-to-record propositions are separately represented for both instruments.

A positive source-link example and negative substitutions of the Form 25 service-return artifact and Form 26 court-submission artifact were added in `Verification.lean`. Code head `e8d67319c598a97a5e921ea75a5f2232cf9a5e4c`; exact-head CI pending. This closes the identified missing typed source-artifact layer if verification passes; it does not establish actual source authenticity or truth.


### Cross-route and same-parent substitution regressions — accepted

Exact-head full CI [51872038073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51872038073) passed for `e9e7ab7f597d5273616e509aea2fda6007814b18`. The Form 24/Form 26 cross-route substitutions, different challenge under the same order, and different Form 25 request under the same challenge are rejected. This closes that bounded scenario audit. Form 24's direct source-document/artifact provenance remains the next refinement; identity linkage alone is not source provenance.


### Form 25/Form 26 source-provenance verification — accepted

Exact-head full CI [51872225535](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51872225535) passed for `e8d67319c598a97a5e921ea75a5f2232cf9a5e4c`, including executable inventory. The separate Form 25 request and Form 26 affidavit source documents/artifacts and their copies are verified.

### Form 24 source-document/artifact provenance — implementation

Added `Regulation20ChallengeFilingSourceEvidence` and `Regulation20ChallengeFilingSourceEvidenceLinked`. The Form 24 challenge instrument and its supporting affidavit now have separate source-document and artifact identities, court-file/capture copies, and independent source-origin/authenticity/artifact-match propositions. Both are linked to the same Form 23 order, originating service event, provider, case reference, challenge and deponent. Positive and negative challenge-artifact and affidavit-artifact substitution examples are in Verification. Code head `f29b5adec4e60168273ec8d5413d5c21206f766d`; exact-head CI `51872513065` queued.


### Form 24 source provenance — accepted

Exact-head full CI [51872513065](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51872513065) passed for `f29b5adec4e60168273ec8d5413d5c21206f766d`, including executable inventory. Form 24 challenge and affidavit artifacts are distinct and source-linked to their court-file/capture copies and the originating Form 23 service event.

### s 5B(1)(b) application/direction source provenance — extension

Extended `Section5BDirectionApplicationSourceLink` with source-document/artifact identities for the section 4 application, Form 16 direction and application affidavit, including court/capture copies and explicit source-origin, authenticity-assessment and artifact-match propositions. Added negative substitutions of the application capture artifact and direction court-record artifact. Code head `996b4fe8a93afa09ae5a59d1b7ac4c89c1f29fce`; exact-head CI pending.


### Form 16 source-key separation correction — 26 December 2026

The first s 5B(1)(b) source-link draft equated the Form 16 artifact identity with the logical direction identity. These are different key domains and must remain distinct. The source link now carries `directionIdentity` and its court-record copy separately from `directionArtifactIdentity` and its court-record copy. The direction identity is joined to the prescribed-direction definition; the artifact is joined to its record copy. A negative instrument-identity substitution regression was added. Latest head `8494663a16d2355225cd18d23d0ade8689e6481b`; exact-head CI pending.


### Composite Form 24 and Form 25/Form 26 source links — implementation

Added two composite predicates in `Section5BServiceTiming.lean`. `Section5BRemovalOrderChallengeAffidavitDocumentarySourceLinked` composes the offence-side Form 24 affidavit/deponent route with `Regulation20ChallengeFilingSourceEvidenceLinked`. `Section5BAdditionalEvidenceAffidavitDocumentarySourceLinked` composes the Form 26 offence-side affidavit/deponent route with `Regulation20AdditionalEvidenceSourceEvidenceLinked`. Positive examples demonstrate that the offence-side route and documentary source packet consume the same Regulation 20 join. Code head `ee76a47f2b419e78ef37ea2c841fe502f72fd5a3`; exact-head CI pending.


### s 5B(1)(b) application/direction source provenance — accepted

Exact-head full CI [51873023892](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51873023892) passed for `8494663a16d2355225cd18d23d0ade8689e6481b`, including executable inventory. The source packet now carries distinct s 4 application, Form 16 direction and application-affidavit source documents/artifacts and their copies. Direction instrument identity is distinct from its artifact identity. Negative substitution regressions passed.


### Composite Form 24 and Form 25/Form 26 source links — accepted

Exact-head full CI [51873233200](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51873233200) passed for `ee76a47f2b419e78ef37ea2c841fe502f72fd5a3`. The Form 24 and Form 25/Form 26 source-document/artifact packets are composed with the matching s 5B(11)(b) affidavit/deponent route links through their shared Regulation 20 source joins.

A further source-record hardening increment adds nonzero transaction identity requirements and rejects Form 24/25/26 source-document and deponent substitutions. Head `705d4027d8c46bf7d17bb4e2f838625ffc82f0e8`; exact-head CI pending.


### Form 24/25/26 source identity hardening — accepted

Exact-head full CI [51873586687](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51873586687) passed for `705d4027d8c46bf7d17bb4e2f838625ffc82f0e8`. This includes nonzero source transaction identities and negative Form 24/25/26 source-document and deponent substitutions.

A further refinement binds each source artifact to the relevant Regulation 20 identity-link copy: Form 24 challenge and affidavit artifacts, Form 25 request service-return/capture artifacts, and Form 26 affidavit capture/court-submission artifacts. Code head `97b28a1a08cba2591bb14a306313082af8fa8d0c`; exact-head CI pending.


### Form 24/25/26 artifact-to-transaction identity joins — accepted

Exact-head full CI [51873857067](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51873857067) passed for `97b28a1a08cba2591bb14a306313082af8fa8d0c`. The Form 24 challenge and affidavit artifacts match their Regulation 20 filing identity-link copies; Form 25 request artifacts match service-return/capture copies; Form 26 affidavit artifacts match capture/court-submission copies. This closes the bounded Form 24–26 source-record join refinement.
