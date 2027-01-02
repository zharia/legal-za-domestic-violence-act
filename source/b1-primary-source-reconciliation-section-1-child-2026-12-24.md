# B1 primary-source reconciliation — section 1 “child” definition

**Date:** 24 December 2026  
**Provision:** Domestic Violence Act 116 of 1998, s 1(1), definition of “child”  
**Amending authority:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed p. 4  
**Commencement:** unresolved from the permitted Act/amending-Act text. Act 14 of 2021 s 28(1) subjects this amendment to proclamation; the proclamation is outside the permitted corpus and is not used to establish an effective date.  
**Status:** Bounded source-parent validation; exact text matches the existing transcription.

## 1. Enacted text and collation

The enacted definition is:

> “child” means a person under the age of 18 years;

The existing exact Gazette collation records the same wording in the current repository transcription, with no lexical or punctuation discrepancy. This note reuses that complete s 2 collation and the existing page-image coverage record; it does not claim a fresh visual inspection of printed folio 4.

Primary source: https://www.justice.gov.za/legislation/acts/2021-014.pdf  
The former commencement-source URL is deliberately not relied upon: proclamations are outside the permitted corpus. The effective date remains unresolved under the DVA-only source restriction.

## 2. Canonical B1 hierarchy

Canonical source unit: `DVA:s1-def:L115:child`.

The s 1(1) lead-in remains the contextual qualifier. “Child” is one unnumbered definition parent beneath s 1(1). The definition contains no enacted paragraph, subparagraph or enumerated child units. The phrase “a person under the age of 18 years” is the parent's operative text, not a fabricated nested source-unit list.

The source-unit register already contained this parent candidate at transcription line 115. It is now promoted to a validated definition parent. No new locator row is required and the 589 labelled-unit extraction count is unchanged.

## 3. Semantic boundary and legal effect

The operative age condition is strictly under 18. In the model's integer-age abstraction, age 17 satisfies the predicate and age 18 does not. The statutory wording does not say “18 or younger”, nor does it create a discretion to extend the definition to an adult.

This is a defined-person/status rule. It does not, by itself, create a duty, power, remedy, offence, representative appointment or application entitlement. Those consequences arise only where another provision uses the defined class and supplies its own additional conditions.

Do not collapse the separate statutory routes:
- section 4(1)(a)'s child-in-care extension to the complainant definition, which still depends on the principal complainant's own qualifying status;
- section 4(4)'s independent capacity for a child to apply personally or through a person acting on the child's behalf, without making parental/guardian/other-person consent or assistance a prerequisite; and
- section 7 child-related safeguards, which must be assessed against their own operative wording and conditions.

## 4. Existing Lean representation and consumer links

The shared core predicate in `DomesticViolence/Model.lean` is:

```lean
def IsChild (ageInYears : Nat) : Prop := ageInYears < 18
```

`DomesticViolence/Definitions.lean` states the definitional equivalence `child_iff_under_eighteen`. Existing verification examples cover the positive 17-year-old and negative age-18 boundary.

The existing A5 work already consumes the predicate in the section 4 routes:
- `ComplainantDefinitionAssessment.Qualifies` and `Section4ComplainantDefinitionLinkedCompliant` constrain the child-in-care alternative and bind the assessed person to the applicant;
- `Section4ChildApplicationCapacityAvailable` separately models the s 4(4) child's own application capacity or a person acting on the child's behalf.

The existing s 7 child/address-protection link is separately recorded in `source/section-1-child-definition-section-7-address-protection-link.md`. These are consumer links, not additional source children of the definition.

This tranche changes no Lean declarations, executable model or tests. It records source hierarchy and legal-effect boundaries; it does not claim a fresh Lean build or CI run. Existing CI records remain tied to their exact code heads and do not certify this documentation commit.

## 5. Acceptance and remaining work

- [x] Anchor the definition to Act 14 of 2021, s 2, GG 45824, printed p. 4.
- [x] Correct the commencement record: Act 14 s 28(1) requires proclamation, but the proclamation is outside scope; effective date unresolved.
- [x] Reuse the existing exact Gazette/transcription collation and state the image-review limitation.
- [x] Validate canonical source unit `DVA:s1-def:L115:child` as one unnumbered definition parent.
- [x] Preserve the strict under-18 boundary, including rejection at exactly 18.
- [x] Distinguish the definition from the separate s 4 and s 7 operative routes.
- [x] Record the existing Lean predicate and consumer links without claiming new code verification.
- [ ] Complete the remaining section 1 definition parent/child dispositions, version boundaries and consumer-use review.
- [ ] Complete A1 source-currency/discrepancy disposition, B2 semantic acceptance and A5 operative-use coverage.
- [ ] Obtain independent South African legal review.

**This closes one bounded section 1 B1 definition-parent tranche only. It does not close A1, B1, B2, A5 or the Act as a whole.**


## U-272 source-unit mapping — 2 January 2027

The unnumbered child definition parent `DVA:s1-def:L115:child` is a single source unit: a person under 18 years. The model predicate is strictly `ageInYears < 18`; age 17 qualifies and age 18 does not. No external child-law classification is imported.

Implementation: `DVAActOnly/ChildSourceUnits.lean`, one-entry source inventory, exact iff theorem, explicit 17/18 boundary theorems, active-core projection and executable Main inventory. Exact-head full CI pending.
