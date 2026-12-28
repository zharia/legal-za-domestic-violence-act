# DVA section 1 — domestic-violence umbrella composition — 28 December 2026

## Statutory anchor

DVA s 1(1), definition of “domestic violence”, paragraphs (a)–(j), as amended by Act 14 of 2021 s 2. The definition enumerates sixteen forms: physical abuse; sexual abuse; emotional, verbal or psychological abuse; economic abuse; intimidation; harassment; sexual harassment; related person abuse; spiritual abuse; damage to property; elder abuse; coercive behaviour; controlling behaviour; exposure of a child to domestic violence; unauthorised entry; and residual conduct in paragraph (j).

Paragraph (j) alone carries the concluding condition: the behaviour must harm, or inspire the reasonable belief that harm may be caused to, the complainant. That condition is not a global condition for paragraphs (a)–(i).

## Act-only implementation

Added `DVAActOnly/DomesticViolenceUmbrella.lean`, imported into `DomesticViolenceActCore.lean`.

- `DVASection1DomesticViolenceEvidence` is a sixteen-constructor typed union, one constructor per statutory form.
- `DVASection1DomesticViolenceEvidenceForm` derives the statutory form from the constructor and its underlying facts.
- `DVASection1DomesticViolenceEvidenceComplainantIdentity` derives the complainant identity from the selected evidence.
- `DVASection1DomesticViolenceEvidenceQualifies` delegates to the existing form-specific predicate; it does not use an opaque success flag.
- `DVASection1DomesticViolenceFacts` carries the claimed form, complainant identity and typed evidence. `DVASection1DomesticViolenceQualifies` requires form/evidence agreement, same-complainant identity and the selected constituent predicate.

The residual constructor delegates to `DVASection1ResidualDomesticViolenceQualifies`, which retains the paragraph (j) requirements: behaviour towards the complainant, other than forms (a)–(i), and actual harm or reasonable belief of harm. No global harm condition is added to forms (a)–(i).

Respondent and third-party attribution is not replaced by a universal actor condition. Where a constituent form expressly requires respondent/actor identity or third-party attribution, its own predicate retains that requirement. The DVA's section 1 respondent and third-party actor definitions and s 1(2)(c) deeming remain distinct models. This avoids adding a condition to forms whose statutory text does not state it.

## Regressions

- Positive physical-abuse case: delegates to the physical-abuse predicate without importing paragraph (j)'s harm test.
- Negative form mismatch: physical evidence cannot qualify under a claimed sexual-abuse form.
- Negative complainant mismatch: evidence for a different complainant cannot qualify.
- Negative residual case: residual conduct without actual harm or reasonable belief does not qualify.
- Positive residual case: reasonable belief of harm satisfies the residual harm limb when the other residual conditions hold.

The sixteen underlying modules retain their own positive, negative and boundary regressions. The umbrella adds composition and identity checks without rewriting their substantive predicates.

## Verification

Code commits: `b873d4b7157b47d4c9b0ea166aa39a9da2efcc0b` (typed union and composition), `3f7be34656d5099a89d9ac07643e7645cce760e9` (core import and exported theorems). Exact-head full CI [52210318016](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52210318016) passed at code head `eaec8f53011d084ed00d61ebc5f7022b3724eba2`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
