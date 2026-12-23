# Section 11(1)(a) — support-person count includes the attending support person

**Date:** 23 December 2026  
**Source:** DVA s 11(1)(a), read with the separate limits in paragraphs (f) and (g). The attendance regime in subsection (1) is retained; Act 14 of 2021 s 17 substituted subsection 11(2), not subsection (1). See `source/section-11-exact-gazette-collation.md` for the amendment boundary and Gazette authority.  
**Lean:** `DomesticViolence/ProceedingsAndCosts.lean` — `Section11SupportAttendancePermitted`; `DomesticViolence/Verification.lean` — positive three-person cases, fourth-person rejections, and new zero-count rejection for each party.  
**Semantic correction:** when the attendee invokes the support-person route for a party, that attendee is one of the persons counted under that party's maximum. The model therefore requires the corresponding party-specific count to be at least one and no more than three. A zero count cannot coherently admit an attendee as a support person. The complainant and respondent counts remain independent; no cross-party aggregate cap is introduced.  
**Regression coverage:** existing positive cases at three for each party, negative cases at four, and new negative cases at zero for each party.  
**Status:** exact-head full Lean CI passed in [run 51425699968](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51425699968), against code head `b5be079c43eab634a6ae69329b71a12f6f6bb96a`. The run includes pinned-toolchain build and executable model inventory.  
**Interpretive boundary:** this is a consistency condition inherent in identifying the present attendee as one of the support persons. It does not prescribe how the court counts persons in a real hearing or impose any additional qualification on a support person.
