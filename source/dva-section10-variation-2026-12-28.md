# DVA section 10 — variation or setting aside of a final protection order

**Date:** 28 December 2026  
**Provision:** DVA s 10(1)–(3); subsections (1) and (2) substituted by Domestic Violence Amendment Act 14 of 2021, s 16; subsection (3) retained  
**Primary source:** GG 45824, 28 January 2022, printed p. 52; commencement/effective interval unresolved within the permitted Act/amending-Act corpus

## Statutory structure

- **s 10(1)(a):** either complainant or respondent may apply to vary or set aside a final s 6 protection order, upon written notice to the other party and the court concerned, in the prescribed manner.
- **s 10(1)(b):** if the other party opposes, they must within 10 days after service of the application notice give written notice to the applicant and court setting out the grounds and facts of opposition.
- **s 10(2):** the court may issue a variation/setting-aside order only if satisfied that circumstances have materially changed since the original order, good cause is shown, and proper service has been effected on the respondent. If the complainant applies, the court must additionally be satisfied that the application is made freely and voluntarily.
- **s 10(3):** if the order is varied or set aside, the clerk forwards the prescribed notice to both complainant and respondent.

## Lean implementation

Added `DVAActOnly/Section10Variation.lean` and integrated it into `DomesticViolenceActCore.lean`. The module composes with the existing s 10(3) qualified-clerk notice-forwarding predicate.

### Application and opposition

The application binds the s 6 order, court, applicant role and identity, other-party identity, written notice to both the other party and court, and prescribed manner. The opposition route binds the opposing party, applicant, court and order; it requires written notice to both recipients and grounds/facts, with the opposition date no later than ten days after service of the application notice.

### Court decision

The court decision is discretionary. If an order is issued, all three statutory satisfaction findings are required. The freely-and-voluntarily proviso applies only where the applicant is the complainant; a respondent applicant is not subjected to that additional condition.

### Clerk notice

The existing s 10(3) clerk duty is composed with the court decision and binds the notice to the same protection order, court, complainant and respondent.

## Scope exclusions

The prescribed application and notice manners remain opaque. No external court rules or service regulations are imported; the statutory ten-day period is modelled directly.

## Verification

Implementation commits: `c3291a4e8b4471b3699837dea3928535a47f45e0`, `0994073d190092cf20d58b1d6120e24ea15f3ba0`, `812a0e5d26f98925b301576e3b28fe53eb0a3322`, and `89bfbd77cca7cf9f191846a5a8e7f2c88a3b25ef`. Core integration commit: `649633bc44ae2c74e9150643b95a740e718d60de`.  
Exact-head full CI [52299325433](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52299325433) passed at code head `89bfbd77cca7cf9f191846a5a8e7f2c88a3b25ef`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

Act 14 of 2021, s 16, GG 45824, printed p. 52; exact enacted operation is collated in `source/section-10-exact-gazette-collation.md`: https://www.justice.gov.za/legislation/acts/2021-014.pdf


## Section 10(2) application prerequisite correction — 30 December 2026

The active `DVAActOnly/Section10Variation.lean` model now requires a s 10(1) application to have been made before a s 10(2) variation/set-aside order may be issued. The court's discretion remains intact: an application does not compel the court to issue an order. A theorem projects the prerequisite and a negative regression rejects an order with `applicationMade := False`. Exact-head full CI [52630567423](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52630567423) passed all gates, including executable inventory. This accepts the bounded s 10(2) application-prerequisite correction only; AR-064 remains open. The old proclamation-based version selector is quarantined and does not supply an active effective date.


## Section 10 procedural regression completeness increment — 30 December 2026

The active DVA-only model now has separate negative regressions across s 10(1)(a) application gateway, written notice, prescribed manner, s 6 order and party/court identity; s 10(1)(b) service, ten-day window, opposing-party/applicant/order/court identity, written form, both notice destinations and grounds/facts; s 10(2) each satisfaction finding and order/applicant identity; and s 10(3) notice to both parties and prescribed manner. A positive boundary preserves the court's discretion not to issue an order. The first expanded-test run [52631494392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52631494392) failed compilation because three clerk-notice regressions preceded their fixture declarations. They were moved after `s10ClerkNotice` in commit `b079b5c1270e864717f5850ec967b7019a0347ba`; corrective exact-head full CI [52631817958](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52631817958) passed all gates, including executable inventory. The expanded s 10 regression tranche is accepted; full AR-062–065 semantic/source/version/reverse-traceability review remains open.
