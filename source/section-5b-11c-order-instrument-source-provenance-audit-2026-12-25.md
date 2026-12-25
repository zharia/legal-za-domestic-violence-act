# Section 5B(11)(c) order-instrument source provenance — 25 December 2026

## Scope

The accepted Act/Regulation 20 lifecycle already binds Form 23 order artifact, communication and removal-term identities across the order, service return and captured record. For the variation route it similarly binds Form 27 variation artifact, communication and operative terms across instrument, return and capture. Those are record-copy continuity checks; they do not identify the underlying source origin or record an authenticity assessment.

This increment adds a separate provenance wrapper. It does not alter the statutory offence predicate or replace the accepted lifecycle link.

## Model addition

`Regulation20CourtInstrumentSourceEvidence` represents an original removal order or a variation instrument with:
- source-document and court-record source-document identities;
- source-artifact and court-record artifact identities;
- instrument identity and court-record copy;
- optional parent instrument identity (absent for an original order; the original order for a variation);
- communication and removal-term identities and their court-record copies;
- issuing-court and issuing-judicial-officer identities and their court-record copies; and
- explicit evidence propositions for source origin, an authenticity assessment, source-artifact/court-record correspondence and issuance-record/court-record correspondence.

`Section5BRemovalOrderRegulation20SourceProvenanceLink` composes this with the accepted cross-module lifecycle. It requires the source original-order artifact to match Form 23 and the Act issuance event. Where Form 27 exists, it requires the variation source artifact to match Form 27, the same original-order parent, communication and operative terms, and the same issuing court.

The existing no-challenge/original-order route remains separate and requires the absence of a variation source record.

## Evidentiary boundary

The model requires that an authenticity assessment be recorded; it does not derive that assessment from identifier equality. `authenticityAssessmentRecorded` is an explicit evidence input, not a theorem that an instrument is genuine. The issuing court and judicial officer identities are likewise documentary tokens requiring external verification. A passing proof establishes that the supplied records are mutually consistent under the model, not that the court in fact issued the source instrument.

## Regression coverage added

- positive source provenance for an original order followed by a Form 24 challenge and Form 27 variation;
- positive source provenance for the original-order/no-challenge route;
- rejection of a substituted original-order artifact even if its copied court-record ID is also substituted;
- rejection of a Form 27 source record with the wrong parent order;
- rejection where no authenticity assessment has been recorded; and
- rejection of a court-record source-document reference that differs from the source record.

## Verification status

Code commits:
- `4ef7393b6635a4db0c28d81f9eaf4adab67af318` — source-evidence types and lifecycle wrapper.
- `ef602e59548e3fbbabc396c950a34b93be16042f` — positive and negative original/variation source-provenance regressions.
- `f7aeb9258fd9522a4cd4a6e62613800e5a29fdf1` — explicit record type annotations in the calendar-source regression fixtures after CI exposed Lean elaboration ambiguity.

Exact-head CI for `f7aeb9258fd9522a4cd4a6e62613800e5a29fdf1` is running. This increment is not accepted until the full Lean build and executable model inventory pass.


## Verification correction — 25 December 2026

The first proof correction (`09f336e3dd2c62257eb1e0445961fe57876532d8`) still left the lifecycle fixture projections opaque in the source-link regression goals. The next correction (`eb4f7167246b0ccf8d5f098c64a8454502677862`) explicitly unfolds the underlying original-order and variation lifecycle fixtures and their Form 23/Form 24/Form 27 source fixtures in the simp sets. Exact-head full CI [51850394660](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850394660) has passed whitespace, proof-hole, Lake and full Lean build steps; executable model inventory is still running. Do not mark the source-provenance increment accepted until that final step passes.


## Verification correction — 25 December 2026 (latest)

The exact-head run [51850394660](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850394660) still failed because the source-provenance proofs left the lifecycle predicate opaque. The latest proof revision, `941862f8eb3c0111242c8bb4cbfad84ca1980f15`, now unfolds `Section5BRemovalOrderRegulation20LifecycleLinked` itself in the six source-provenance regression proof sets, in addition to the underlying lifecycle fixtures. Exact-head full CI [51850758100](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850758100) has passed whitespace, proof-hole, Lake and full Lean build steps; executable model inventory remains in progress. Acceptance remains pending.


## Verification correction — 25 December 2026 (issuance-event predicate)

Exact-head run [51850758100](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51850758100) passed whitespace, proof-hole, Lake and full Lean build stages, but failed executable model inventory on two source-provenance regression proofs. The residual goals retained `Section5BRemovalOrderIssuanceEventLinked` and `Section5BRemovalCommandEventIdentityLinked` after the lifecycle wrapper was unfolded. Added explicit unfolding of those predicates and `Section5BRemovalOrderDuty` to seven relevant simp sets in `DomesticViolence/Verification.lean`. Correction commit: `fcb5f7658c2a6c7df6bca2a5d6d1da30ed81d8bc`. **Accepted:** exact-head full CI [51851454762](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51851454762) passed for `fcb5f7658c2a6c7df6bca2a5d6d1da30ed81d8bc`, including the executable inventory. This accepts the formal source-provenance consistency checks, not the authenticity or factual truth of the underlying order.
