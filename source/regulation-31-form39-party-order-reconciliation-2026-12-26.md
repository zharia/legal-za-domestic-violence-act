# Regulation 31 — Form 39 party and order particulars reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 31 at printed p. 283 and Form 39 at printed p. 358.  
**Related Act provision:** DVA s 10(3), read with s 10(1)–(2).  
**Lean:** DomesticViolence/RegulationSemantics.lean; regressions in DomesticViolence/Verification.lean.

## Form 39 field audit

The existing model represented the court/case, complainant/respondent, existing protection order/date, whether the order is set aside or varied, variation terms where applicable, court-order date and magistrate signature. The field audit added:

- Applicant ID number or date of birth.
- Respondent ID number or date of birth.
- The issuing court of the original protection order, independently of the generic order/date reference.
- The place at which the court's variation/set-aside order is dated.

The existing typed applicant role and requested-relief fields continue to distinguish whether the complainant or respondent applied and whether the relief requested was variation or setting aside. The court outcome remains independent of the requested relief; variation terms are required when the court actually varies the order.

## Workflow and boundaries

Regulation 31(1) requires a notice substantially corresponding with Form 39. Regulation 31(2) requires the clerk to forward it to both complainant and respondent, either by personal handover or electronically. Existing service-forwarding predicates continue to bind the correct recipient, notice and clerk, and apply certified-copy handling to personal handover. The existing Regulation 30–31 workflow join preserves case, application, party, applicant-role and protection-order continuity.

These form particulars do not determine whether the court was entitled to grant relief under s 10(2), nor do they collapse the court's actual outcome into the applicant's requested relief.

## Verification

Added negative regressions for omitted applicant/respondent ID-or-date-of-birth, original-order issuing court and court-order place. Code head 24ef7965edf37dce6494ff0c85127b04fc2a34e5; exact-head CI pending.


### Form 39 typed identity continuity — 27 December 2026

The Form 39 content model now carries positive identities for the case, complainant, respondent, applicant and existing protection order. A new identity predicate binds those values, plus the typed applicant role, to the Regulation 31 identity link. This ensures that the actual notice content cannot silently diverge from the Form 38 application and forwarding records while a parallel identity structure remains internally consistent. Negative regressions reject a substituted applicant and respondent. The court outcome remains distinct from the requested relief; this increment does not decide the merits of the court's decision. Exact-head CI pending.


### Regulation 31 shared Form 39 artifact / separate party deliveries — 27 December 2026

Corrected an over-restrictive source-evidence assumption: the prior predicate required the court-record Form 39 artifact, complainant copy artifact and respondent copy artifact to have pairwise-distinct binary artifact identities. Regulation 31(2) requires the same Form 39 notice to be forwarded to both parties; it does not require three distinct PDF/file artefacts. Removed those binary-artifact inequality constraints. The source predicate still requires each artifact reference to match its corresponding court/forwarding record, and it still requires distinct complainant and respondent forwarding-record identities. Replaced the old negative tests that rejected shared artifacts with a positive regression allowing one Form 39 artifact to serve both deliveries and a negative regression rejecting collapse of the two forwarding events into one record. The model distinguishes legal notice identity and recipient-specific delivery events from binary packaging. Exact-head CI pending.


### Regulation 31 party-specific delivery-mode provenance — 27 December 2026

`Regulation31NoticeSourceEvidence` now records separate typed delivery modes for the complainant's and respondent's Form 39 forwarding events. The source-evidence predicate requires each recorded mode to equal the corresponding party-specific `Regulation31PartyForwarding.deliveryMode` in the integrated Regulation 30–31 workflow. Added negative regressions rejecting a source record that substitutes electronic delivery for the complainant's in-person event, or in-person delivery for the respondent's electronic event. The positive fixture uses mixed modes and continues to require distinct forwarding record identities, while correctly permitting reuse of the same underlying Form 39 digital artifact for both deliveries. This strengthens traceability without imposing an unsupported requirement that each recipient receive a separately generated document artifact. Exact-head CI pending.


### Exact-head verification — Regulation 31 party-specific delivery modes — 27 December 2026

The Regulation 31 delivery-mode provenance fields and both negative regressions passed the complete CI pipeline at code head `e4886969bd06b4a79cc1226a9c84e455c30081f2`, Actions run [52130810800](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52130810800). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The preceding semantics-only commit `ad9c17d0c94f03a426d3553d623de1c0980e7882` failed model inventory because the new source fields had not yet been populated in the positive fixture; the fixture and regression commit then passed. This failure remains in Actions history.
