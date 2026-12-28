# DVA section 4(5)–(6) — out-of-hours consideration and supporting affidavits — 28 December 2026

## Section 4(5): consideration outside ordinary hours

`DVASection4OutsideHoursConsiderationAvailable` is an eligibility predicate for the court's permissive power; it does not turn the power into a duty to hear every application outside ordinary hours. It requires a qualifying s 4(1)(a) application, a DVA-defined court, identity continuity between the court and application court, information in the application supporting the reasonable-belief condition, the court's satisfaction of that condition, and the immediate-harm basis concerning the same complainant. It permits consideration outside ordinary court hours or on a non-ordinary court day.

The model deliberately does not add a separate 'urgent application' prerequisite: s 4(5)'s enacted test is the reasonable-belief/immediate-harm test. The distinct urgent direct-submission route remains in s 4(1)(b)(ii).

## Section 4(6): supporting affidavits

`DVASection4SupportingAffidavitMayAccompany` models the permissive wording. It does not require every application to have an affidavit. Where an affidavit accompanies an application, the deponent must have knowledge of the matter concerned. `DVASection4SupportingAffidavitApplicationLinked` binds the affidavit record to the same application identity.

## Regression coverage

- s 4(5) positive out-of-hours consideration with a qualifying court and immediate-harm basis.
- s 4(5) negative where immediate-harm basis is absent.
- s 4(6) positive accompanying affidavit by a person with knowledge.
- s 4(6) negative accompanying affidavit without knowledge.
- s 4(6) positive application without an accompanying affidavit, preserving the permissive character.

No affidavit contents, prescribed forms, external court tests, or delegated instruments are imported. The DVA-defined court class is consumed; external court qualification remains opaque.

## Verification

The first full run [52339973503](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52339973503) exposed two incorrect conjunction projections in the extraction theorems; the underlying model and examples compiled. The projections were corrected using explicit conjunction decomposition. Corrected code commit: `b430d82dde19be232021bf23a805cbfd4397c193`. Exact-head full CI [52340314740](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52340314740) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**