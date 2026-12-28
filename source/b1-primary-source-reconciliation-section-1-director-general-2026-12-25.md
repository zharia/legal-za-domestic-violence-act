# B1 primary-source reconciliation — section 1(1) “Director-General”

**Review date:** updated 28 December 2026  
**DVA anchor:** s 1(1), defined term “Director-General”  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 6  
**Commencement:** not established from the permitted Act/amending-Act text; no external proclamation is imported under the binding DVA-only mandate  
**Status:** B1 definition-parent hierarchy and legal-effect classification reconciled using the existing exact Gazette collation. No Lean code changed; no fresh page-image inspection is claimed.

## 1. Source and version

“Director-General” is one of the new defined-term identities inserted by Act 14 of 2021 s 2 as part of the whole-section substitution of DVA s 1. The enacted definition identifies the office as the Director-General: Justice and Constitutional Development. The existing exact-text collation compares the Gazette wording with the current working transcription and records an exact match, including the colon and office title.

The Act 14 of 2021 s 2 amendment supplies the definition text. Its commencement date is not stated in that provision. The project mandate excludes commencement proclamations and other non-amending instruments, so the effective date is left unresolved. The existing page-image coverage register records inspection of the Act 14 s 2 sequence; this note does not claim a fresh image inspection. No later amendment to this definition is identified in the bounded version register used for this tranche.

## 2. B1 hierarchy

Canonical source parent: DVA:s1-def:L180:director-general.

The definition is a single unnumbered parent under s 1(1). It contains no enacted paragraph, subparagraph or enumerated child units. The colon forms part of the office title and is not a hierarchy marker.

## 3. Legal-effect classification

This is a defined-office/status rule. It identifies which statutory office is meant by “Director-General” when the Act assigns a function to that office. It does not itself appoint an office-holder, create an independent duty or confer an additional power. Appointment, incumbency and actual exercise of a function remain external facts or are supplied by the operative provision.

The DVA-only model is now `DVAActOnly/DirectorGeneral.lean`, which identifies the defined office as Justice and Constitutional Development without importing any external office-holder or appointment law. The s 18B(1)(b) consultation-office entry is bound to this defined office. The five specifically named departmental Directors-General and the expressly titled Health and Communications and Digital Technologies offices remain distinct. The model does not identify or authenticate an incumbent. Exact-head full CI [52198886411](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198886411) passed at `2a69d507aa735e818b0aa9fd593095990c08b1cf`.

## 4. Acceptance and remaining work

- [x] Anchor the definition to Act 14 of 2021 s 2, GG 45824, printed folio 6.
- [x] Reuse the existing exact Gazette/transcription collation and state the page-image-review limitation.
- [x] Validate one unnumbered definition parent with no enacted children.
- [x] Preserve the office-title colon and full institutional designation.
- [x] Distinguish office identity from appointment, duty and power.
- [ ] Complete the remaining section 1 parent/child and version dispositions.
- [ ] Complete the full A1 retained-text redline, discrepancy disposition and independent legal review.

**This closes one bounded section 1 B1 definition-parent tranche only. It does not close A1, B1, B2, A5 or the whole Act.**

## 5. Related records and primary sources

- Exact Gazette collation: source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md.
- Current 52-definition sequence: source/section-1-current-definition-sequence-reconciliation.md.
- Act 14 of 2021: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf


## Act-only formalisation update — 28 December 2026

The new `DVAActOnly/DirectorGeneral.lean` module formalises the defined office and is integrated into the core. The s 18B(1)(b) consultation office now references that DVA-defined office; the five named departmental Directors-General remain distinct. Exact-head full CI [52198886411](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198886411) passed. The commencement date remains unresolved under the DVA-only source restriction.
