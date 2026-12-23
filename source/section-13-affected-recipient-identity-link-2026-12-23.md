# Section 13(1)(a) — identity of the person affected by the document

**Date:** 23 December 2026  
**Source:** DVA s 13(1)(a), substituted by Domestic Violence Amendment Act 14 of 2021 s 19, Government Gazette 45824, printed folio 54; effective 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact collation: `source/section-13-exact-gazette-collation.md`.  
**Lean:** `ProceedingsAndCosts.lean` — `Section13ServiceRecipientIdentityLink`, `Section13ServiceRecipientIdentityLinkedCompliant`, `section13_service_requires_same_affected_recipient`; `Verification.lean` — positive, mismatched-recipient and missing-recipient regressions.  
**Status:** exact-head CI passed in [run 51416087730](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51416087730), code head `8ce5671cf3b5a11aa835d2d16667deeaa17042e9`.

## 1. Gap

The base `Section13ServiceFacts` already represented the authorised actor, statutory place alternatives, immediate service, prescribed manner and a proposition that the document was served on the person affected. That last proposition did not identify the intended recipient or correlate the service event to that recipient.

## 2. Identity link

`Section13ServiceRecipientIdentityLink` carries the service facts, the identity of the person affected by the document and the identity recorded as actually served. Compliance composes the complete base `Section13ServiceCompliant` predicate with exact identity equality.

The wrapper does not assume that the person affected must always be the complainant or always the respondent; the correct recipient depends on the document and statutory context. The identity correlation is intentionally neutral about that classification.

## 3. Regressions

- Positive: service is recorded on the same identity as the person affected.
- Negative: service on a different identity is rejected.
- Negative: missing served-person identity is rejected.

## 4. Scope boundary

This is an identity-consistency link, not proof of physical service, a complete proof-of-service record, or an exhaustive document packet schema. The statutory actor/place/immediacy/prescribed-manner requirements remain in the base predicate. The s 13(1)(b) shared-residence hand-service link is separately documented in `section-13-shared-residence-service-definition-link-2026-12-23.md`.
