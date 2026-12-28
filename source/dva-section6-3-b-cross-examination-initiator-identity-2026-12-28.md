# DVA section 6(3)(b) — cross-examination restriction initiator identity — 28 December 2026

## Statutory requirement

Where the Magistrates' Courts Act ss 51A and 51C do not apply, s 6(3)(b) permits the court, in the interests of justice, to order the restriction on its own accord or at the request of the complainant or a witness in a domestic relationship with the respondent. The respondent must be unrepresented for this residual protection.

## Act-only implementation

Refined `DVASection6CrossExaminationRestrictionFacts` and `DVASection6CrossExaminationRestrictionPermitted` in `DVAActOnly/Section5And6ProtectionOrders.lean`.

The model now records the complainant identity and requesting-party identity. Court-initiated action requires no requesting party; a complainant request must identify the complainant; a witness request must identify the witness carried by the domestic-relationship evidence, whose respondent identity must match the respondent in the proceeding and whose DVA domestic relationship must be established. Existing external ss 51A/51C exclusion, unrepresented-respondent and interests-of-justice conditions remain intact.

The ordered restriction still prevents direct respondent cross-examination and requires questions to be put to the court and accurately repeated.

## Regression coverage

- Positive court-initiated route.
- Positive complainant-request route.
- Positive domestic-relationship witness-request route.
- Negative complainant requester identity substitution.
- Negative witness requester identity substitution.
- Negative witness respondent identity substitution.
- Negative where external ss 51A/51C apply or respondent has legal representation.

## Verification

Code commit: `be70853bda98f28857e4b78dae985e0e0fb41ffd`. Exact-head full CI [52372345579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52372345579) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `be70853bda98f28857e4b78dae985e0e0fb41ffd`. **Accepted.**

## Scope boundary

Only DVA s 6(3)(b) initiator identity and its existing DVA conditions are modelled. The contents of the Magistrates' Courts Act 1944 remain opaque and are not imported.
