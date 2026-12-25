# B1 primary-source reconciliation — section 1 “expose a child to domestic violence”

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “expose a child to domestic violence”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 11  
**Commencement:** 14 April 2023 under Proclamation R.117/2023  
**Status:** source hierarchy and element-level model correction implemented; exact-head CI pending.

## 1. Source hierarchy

Act 14/2021 s 2 introduces the current definition as one unnumbered parent beneath s 1(1), with two top-level paragraph children:
- (a) see or hear domestic violence; **or**
- (b) experience the effects of domestic violence.

The unnumbered opening words “intentionally cause a child to—” govern both alternatives. Paragraphs (a) and (b) are siblings, not cumulative requirements. The defined term “child” is a person under 18 years of age.

## 2. Formal representation

`ChildExposureFacts` now records:
- the child's identity and age;
- intentionality;
- seeing domestic violence;
- hearing domestic violence; and
- experiencing the effects of domestic violence.

`ChildExposureQualifies` requires a child under 18, intentional causation, and at least one of the three exposure alternatives. The target-match projection binds the exposed child to the same person as the incident target/complainant. This avoids accepting a valid child-exposure fact pattern for a different complainant.

## 3. Regressions

Positive cases cover seeing, hearing and experiencing effects separately. Negative cases cover age 18, absence of intentionality and absence of all three exposure alternatives. Composition regressions cover both same-target acceptance and identity mismatch rejection.

The model does not determine whether the child actually saw/heard the incident or experienced its effects; those remain evidence-backed facts. It does not collapse the “or” into a requirement to prove all three alternatives.

## 4. Acceptance

- [x] Validate one definition parent and two sibling paragraph children.
- [x] Preserve the opening intentionality requirement across both alternatives.
- [x] Preserve the see OR hear OR experience-effects alternatives.
- [x] Apply the under-18 child definition.
- [x] Bind the exposed child to the incident target.
- [x] Add positive, negative, age-boundary and identity regressions.
- [ ] Exact-head full Lean CI, including executable model inventory.
- [ ] Independent South African legal review.

**This closes one bounded B1 definition hierarchy/model increment only. It does not close A1, B1, A5 or the Act as a whole.**
