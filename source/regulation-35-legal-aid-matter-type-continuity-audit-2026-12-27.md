# Regulation 35 — Legal Aid matter-type continuity audit

**Date:** 27 December 2026  
**Model:** `DomesticViolence/RegulationSemantics.lean`  
**Regressions:** `DomesticViolence/Verification.lean`

## Identified gap

The Regulation 35 legal-aid application recorded the DVA case and applicant but did not carry the proceeding's civil/non-civil classification. Separate downstream records could therefore assert a non-civil matter to bypass the civil general-policy conditions, or could carry a civil assessment and a criminal contribution lifecycle for the same case and applicant, without a direct classification contradiction in the identity joins.

## Refinement

Added `proceedingIsCivilMatter` to `Regulation35LegalAidApplication`. The following links now preserve the classification:
- the Legal Aid Regulation 2 general-policy record must agree with the underlying application;
- a Regulation 9 civil merits assessment is accepted only for a civil application;
- a Regulation 31 partial-aid assessment must agree with the application's civil/non-civil classification;
- the Regulation 32 contribution event's civil classification must agree with the partial-aid assessment;
- civil legal-aid exclusions and concurrent-civil-matter decisions are limited to civil applications.

The general-policy model still permits a genuinely non-civil matter to use the non-civil route; it does not impose the civil residence/citizenship gateway on that route.

## Regressions

Added:
- a negative case where a civil application is relabelled non-civil in the general-policy record;
- a positive case where both the application and general-policy record are non-civil;
- a negative case where a non-civil application is paired with a civil Regulation 9 assessment;
- a negative case where a partial-aid assessment disagrees with the application type; and
- a negative case where a civil partial-aid assessment is paired with a criminal contribution lifecycle.

This is a cross-record classification integrity control. It does not decide whether a particular proceeding is legally civil or criminal; that classification remains an evidenced legal input.

## Verification

Semantics commit: `acca4774e1b249b4618b95ce58982b466fa7010e`.  
Fixture commit: `b73d5e873d96f1d21cea9096a01ae067a7158328`.  
Regression commit: `3e98c5f0befd797f3388ca928565c3d4a4405890`.

The matter-type continuity increment passed exact-head full CI at code head `3e98c5f0befd797f3388ca928565c3d4a4405890`, Actions run [52145716017](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145716017). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed.

The semantics-only iteration `acca4774e1b249b4618b95ce58982b466fa7010e` failed because the pre-existing application fixture had not yet been populated with the new matter-type field (run `52145644371`). The fixture correction `b73d5e873d96f1d21cea9096a01ae067a7158328` passed full CI in run `52145670862`; the complete regression head then passed in run `52145716017`. A later documentation-only run `52145818173` failed before toolchain installation because GitHub's elan bootstrap endpoint returned HTTP 503; this was an infrastructure failure, not a Lean or model-inventory failure. The accepted code head remains the successful exact-head run above.
