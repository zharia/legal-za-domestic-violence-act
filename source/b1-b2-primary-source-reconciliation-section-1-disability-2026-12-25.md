# B1/B2 reconciliation — section 1(1) “disability” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), defined term “disability”  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 6  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419  
**Status:** B1 parent hierarchy validated; B2 semantic predicate strengthened. Exact-head CI pending.

## 1. Source and B1 hierarchy

The existing exact-text collation records that the Gazette wording and current transcription match. The definition was inserted by Act 14 of 2021 s 2 and commenced on 14 April 2023. The canonical parent is DVA:s1-def:L182:disability.

The definition is one unnumbered parent beneath s 1(1). The six impairment domains—physical, sensory, communication, intellectual, mental and psychological—are listed in the sentence without enacted paragraph labels. They are not six B1 child units. The definition has no other enacted paragraph or subparagraph children. The existing page-image coverage register records the Act 14 s 2 page sequence; this note does not claim fresh image inspection.

## 2. Semantic requirements

The enacted definition requires a moderate-to-severe limitation of the person's ability to function or perform daily activities, caused by an impairment in one of the six listed domains. The severity threshold, functional/daily-activity limitation, causal relationship and enumerated impairment domain are cumulative. The six domains are alternatives.

This is a defined status/classification rule. It does not, by itself, confer a particular benefit, capacity, remedy or entitlement. Any operative consequence depends on the provision that consumes the defined class.

## 3. Lean formalisation

DomesticViolence/Definitions.lean now extends DisabilityStatus with explicit fields for functional/daily-activity limitation and causation, and adds IsDvaDisability requiring all three cumulative conditions. DisabilityDomain remains a closed six-constructor type matching the enacted list.

DomesticViolence/Verification.lean adds six positive domain examples and negative cases for insufficient severity, absence of functional limitation and absence of impairment causation. These tests establish the internal predicate boundary; they do not authenticate medical facts, diagnose a person, prescribe an assessment method or determine eligibility under other legislation.

## 4. A5 consumer boundary

This increment formalises the definition itself. It does not yet claim that every operative use of “person with a disability” consumes IsDvaDisability. The relevant s 1 consumers and any imported external definitions remain part of the A5/E2 reconciliation. U-094 tracks that consumer gap.

## 5. Acceptance

- [x] Validate one unnumbered definition parent and no fabricated child units.
- [x] Preserve the six impairment domains as alternatives.
- [x] Require moderate-to-severe functional/daily-activity limitation and causal connection to an enumerated impairment.
- [x] Add positive and negative Lean regressions.
- [ ] Pass exact-head full CI including executable inventory.
- [ ] Reconcile each operative consumer of the defined disability class.
- [ ] Complete A1 source-currency and independent legal review.

**This is a bounded B1/B2 definition increment only. It does not close A5, E2 or the whole Act.**

## 6. Sources

- Exact collation: source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md.
- Current definition sequence: source/section-1-current-definition-sequence-reconciliation.md.
- Act 14 of 2021: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf
