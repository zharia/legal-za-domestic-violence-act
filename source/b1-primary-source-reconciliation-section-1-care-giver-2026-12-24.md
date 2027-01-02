# B1 primary-source reconciliation — section 1(1) “care giver” definition

**Review date:** 24 December 2026  
**Checklist anchors:** A1 source authority; B1 definition hierarchy and legal-effect disposition  
**DVA anchor:** s 1(1), defined term “care giver”  
**Amending authority:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 4  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419  
**Canonical source unit:** `DVA:s1-def:L111:care-giver`  
**Status:** B1 hierarchy and legal-effect disposition reconciled for this definition parent. No Lean code changed.

## 1. Source and version

Act 14 of 2021, section 2 substituted section 1 of the principal Act, including the “care giver” definition. The enacted wording is located on printed folio 4 of GG 45824. The existing dedicated exact-text collation compares the complete Gazette wording with the current repository transcription and records a match, including the strict age wording, the alternatives and punctuation. This reconciliation reuses that completed collation and the existing page-image coverage record; it does not claim a fresh page-image inspection.

The substituted section 1 definition commenced on 14 April 2023 under Proclamation R.117 of 2023. No later amendment to this definition is identified in the bounded amendment/version record used for this increment.

## 2. Enacted structure and B1 hierarchy

The canonical source hierarchy is:

`s 1(1) contextual lead-in` → `definition parent: “care giver”`

The definition is one continuous, unnumbered sentence. It contains **no enacted paragraph labels or internal list units**. Its semantic conditions can be represented for analysis, but they must not be fabricated as B1 statutory child units.

| Canonical source unit | Parent | Enacted unit | B1 classification |
|---|---|---|---|
| `DVA:s1-def:L111:care-giver` | s 1(1) | “care giver” means any person older than 18 years who, in relation to a child, a person with a disability or an older person, takes responsibility for meeting the daily needs of, or is in substantial contact with, such person; | Definition parent; a status/classification rule with a strict age condition, a protected-person referent and two alternative qualifying care/contact relationships. |

The grammar yields the following semantic decomposition, **not separate source-unit IDs**:

1. **Person condition:** the person must be older than 18 years. Exactly 18 does not satisfy “older than 18”.
2. **Protected-person referent:** the relationship is in relation to a child, a person with a disability or an older person.
3. **Alternative qualifying relationship:** the person either takes responsibility for meeting that protected person's daily needs **or** is in substantial contact with that person. The alternatives are disjunctive; both are not required.
4. **Shared referent:** “such person” refers back to the protected person in the opening class description.

The phrase “a child, a person with a disability or an older person” is retained as enacted. This note does not redefine those terms, import external eligibility criteria, or add a requirement that the care-giver be formally appointed, paid, resident with the protected person, or exclusively responsible.

## 3. Legal-effect classification

This is a **defined-person/status rule**. It identifies who falls within the statutory expression “care giver”. It does not, by itself:

- impose a universal duty to provide care or maintain contact;
- create an independent application, remedy, offence or penalty;
- confer authority on a person merely because that person provides care; or
- require a court to make a prior designation.

The definition can become legally operative where another provision uses the defined class. The existing A5 work connects the care-giver branch of “functionary” to the typed care-giver qualification in sections 2A(2) and 4(3). That consumer linkage is recorded separately in `source/section-1-care-giver-functionary-consumer-link.md`; it is not a reason to convert this definition into a free-standing duty.

## 4. Lean correspondence and boundary

Existing semantic representation includes `IsCareGiver` / `CareGiverDefinitionAssessment.Qualifies`, preserving the strict over-18 threshold and the alternative daily-needs/substantial-contact limbs. The existing functionary consumer work adds `CareGiverQualification` / `IsDvaCareGiver` and connects the direct care-giver branch to sections 2A(2) and 4(3).

This source tranche does not alter those declarations or claim a fresh Lean verification. The existing source and semantic notes remain the evidence for the A5 consumer implementation. The B1 result here is the authoritative parent classification and the express prohibition on inventing unlabelled child source units.

## 5. Locator and register disposition

The existing nested register already contains the canonical candidate `DVA:s1-def:L111:care-giver` at current transcription line 111. It is promoted from a provisional definition-parent candidate to a validated parent. No additional locator row is created: the definition parent was already included in the 663-row B1 locator ledger. No new section component is added.

## 6. Acceptance and remaining work

- [x] Anchor the definition to Act 14 of 2021, section 2, GG 45824, printed folio 4.
- [x] Reuse the existing complete Gazette/transcription collation; preserve the stated limitation on fresh image inspection.
- [x] Validate the definition parent and its canonical source-unit ID.
- [x] Classify the strict age condition and the two alternative qualifying relationships without inventing statutory child units.
- [x] Distinguish the defined status from an independent duty, power, remedy or offence.
- [x] Record the existing A5 functionary-consumer link separately.
- [ ] Complete the remaining current section 1 definition parent/child dispositions and their version/use boundaries.
- [ ] Complete A1 source-currency/discrepancy disposition and independent legal review.

**This closes one bounded section 1 B1 definition-parent tranche only. It does not close A1, B1, B2, A5 or the whole Act.**

## 7. Primary sources and related records

- Domestic Violence Amendment Act 14 of 2021, section 2, GG 45824, printed folio 4: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023, GG 48419, 14 April 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf
- Existing exact-text collation: `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`
- Existing semantic definition note: `source/section-1-child-and-caregiver-definitions.md`
- Existing A5 consumer note: `source/section-1-care-giver-functionary-consumer-link.md`
- Corrected hierarchy extraction: `source/b1-nested-source-unit-register-2026-12-23.md`


## Act-only formalisation and consumer acceptance — 28 December 2026

`DVAActOnly/CareGiver.lean` now preserves the strict older-than-18 condition, the three DVA recipient classes, and daily-needs responsibility OR substantial contact. The recipient identity is bound to the same recipient's DVA class evidence. Child/disability definitions reuse DVA-only predicates; older-person qualification remains opaque. The functionary care-giver route consumes the nested typed record and binds its person identity to the functionary identity; section 2A reporting regressions cover valid and mismatched identities. Exact-head full CI [52193812557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52193812557) passed at `8530ceb03aefb0284bdda952318436147ef74632`.


## Binding commencement-scope correction — 2 January 2027

The earlier 14 April 2023 date assigned under Proclamation R.117 is superseded. Under the binding DVA source reclassification in `source/primary-source-instrument-manifest.md`, proclamations are historical provenance only and are excluded from the permitted substantive corpus. Act 14/2021 s 28(1) makes commencement of s 2 proclamation-dependent; the effective date for this definition is **unresolved**. The enacted text and source unit `DVA:s1-def:L111:care-giver` remain validated. Do not import R.117 to assign an effective date.


## U-274 source-unit mapping — 2 January 2027

The unnumbered care-giver parent has no enacted paragraph children. The model preserves two alternative routes: taking responsibility for meeting the protected person's daily needs OR being in substantial contact with that person. Both remain under the shared older-than-18 requirement, DVA protected-person recipient class and same-recipient identity binding.

Implementation: `DVAActOnly/CareGiverSourceUnits.lean`, one-entry source inventory, exact two-route image theorem, age/recipient-identity projection and executable Main inventory. Exact-head full CI pending.
