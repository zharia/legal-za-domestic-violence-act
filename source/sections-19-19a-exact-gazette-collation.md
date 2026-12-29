> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

# DVA sections 19 and 19A — exact Gazette collation

**Instrument:** Domestic Violence Amendment Act 14 of 2021, sections 25 and 26.  
**Primary source:** Government Gazette 45824, 28 January 2022, printed folios 60–62 (official PDF: https://www.justice.gov.za/legislation/acts/2021-014.pdf).  
**Current comparison text:** `source/domestic-violence-act-116-of-1998.md`.  
**Collation date:** 20 December 2026.

## Scope and method

This is a bounded provision-level collation of the two operations in Act 14/2021 sections 25–26. It checks the enacted amendment operations, the resulting operative wording, the current working transcription, and the commencement rule. It does not purport to certify a character-by-character comparison of unrelated provisions or the full retained-text redline required for A1.

The Gazette text layer locates section 25 and the replacement section 19 at printed folios 60–62, and section 26 and inserted section 19A at printed folio 62. The printed page images have not been freshly inspected in this tranche; no new image-verification claim is made.

## Section 19 — Regulations

### Amendment operation

Act 14/2021 section 25 substitutes section 19 of Act 116 of 1998 in full. The enacted replacement:

1. Retains paragraph 19(1)(a), concerning forms required to be prescribed.
2. Replaces the former paragraphs (b) and (c) with:
   - State financial assistance for a complainant or respondent without means to pay fees for services under the Act, and for a witness attending proceedings; and
   - legal aid at State expense in appropriate cases, in consultation with Legal Aid South Africa, for a complainant, respondent, person with a disability, older person or child, to assist with a protection-order application.
3. Retains the general regulation-making subjects as paragraphs (d) and (e): matters required to be prescribed, and other matters the Minister considers necessary or expedient to achieve the Act's objects.
4. Retains the requirement that regulations be submitted to Parliament before Gazette publication.
5. Replaces “Minister of Finance” with “Cabinet member responsible for finance” in subsection (2)(b).
6. Changes the offence formulation in subsection (2)(c) from “shall be guilty” / “be liable” to “is guilty” / “is liable”, while retaining the maximum one-year imprisonment term.
7. Removes “of Justice” from the reference to the Minister in the chapeau.

### Operative effect and retained boundaries

The replacement materially expands the express regulation-making subjects to cover State-funded service assistance and legal aid. The existing parliamentary pre-publication control remains. The financial-consultation trigger remains tied to regulations that may result in State expenditure, with the responsible Cabinet member now identified by portfolio rather than by the former title “Minister of Finance”.

The replacement is a whole-section substitution. There is therefore no subsection of the former section 19 to classify as retained from the prior version within this operation. The working transcription reproduces the enacted replacement, including the new paragraphs (b) and (c), the renumbered general paragraphs (d) and (e), and the updated subsection (2) wording.

### Transcription result

The current working transcription matches the enacted section 25 replacement at the bounded provision level. No correction was required.

## Section 19A — Period within which directives and regulations must be submitted to Parliament

### Amendment operation

Act 14/2021 section 26 inserts a new section 19A immediately after section 19. There is no pre-existing section 19A text in the principal Act to retain or replace.

### Subsection (1): directives

- Paragraph (a) requires the directives referred to in sections 18A and 18B to be submitted to Parliament within 12 months from the date of assent of the Domestic Violence Amendment Act, 2021.
- Paragraph (b) requires the responsible Director-General, if the submission is not made within that period, to report the failure and reasons to Parliament before the end of the month following the month in which the 12-month period expires, and thereafter at intervals Parliament may determine.
- Paragraph (c) provides that late submission does not affect the validity of directives submitted after the 12-month period and thereafter issued.

### Subsection (2): regulations

- Paragraph (a) requires the Minister, in terms of section 19(2), to submit to Parliament within 12 months from assent regulations necessary or required for proper implementation and administration of the Act.
- Paragraph (b) requires the Minister to report a failure and its reasons within the corresponding reporting window, and thereafter at intervals Parliament may determine.
- Paragraph (c) provides that late submission does not affect the validity of regulations submitted after the 12-month period and made thereafter.

### Commencement distinction

Section 19A has a distinct commencement rule. Section 28(2) of Act 14/2021 provides that section 19A comes into operation on publication of the Act. The Act was published on 28 January 2022; section 19A therefore commenced on **28 January 2022**.

Section 19, by contrast, was substituted by section 25 and commenced on **14 April 2023** under Proclamation R.117 of 2023. These dates must not be collapsed into a single commencement date merely because section 19A refers to regulations under section 19(2). The 12-month periods in section 19A are expressly measured from the date of assent, 25 January 2022, not from the later commencement of substituted section 19.

### Transcription result

The current working transcription matches the inserted section 19A at the bounded provision level. No correction was required. This collation does not establish whether the relevant departments or Minister in fact met the submission and reporting duties; that is a separate implementation/compliance inquiry.

## Source and version conclusions

| Provision | Operation | Effective date | Result |
|---|---|---|---|
| DVA s 19 | Act 14/2021 s 25 substitutes the whole section | 14 April 2023 | Current transcription matches; no correction |
| DVA s 19A | Act 14/2021 s 26 inserts a new section | 28 January 2022 | Current transcription matches; no correction |

The separate commencement dates are grounded in Act 14/2021 section 28(1)–(2), read with Proclamation R.117 of 2023 for the general commencement date.

## Limitations and A1 status

- Gazette text-layer locators: printed folios 60–62.
- Fresh printed-page image inspection: **not performed** in this tranche.
- Independent South African legal review: **not performed**; remains required.
- Wider retained/amended text redline, including historical versions and the full amendment corpus: remains outstanding.
- No Lean source, ontology, executable code or tests were changed.

This closes only the bounded source-text collation of sections 19 and 19A. A1 remains **OPEN**.

## 7. Subsequent A5 Minister-definition consumer link — section 19(1)

The bounded A1 source collation above remains unchanged. A separate A5 actor link connects an actual s 19(1) regulation-making event to the section 1 Minister qualification, same-person identity and the portfolio responsible on the regulation date. The predicate is conditional on a regulation actually being made and does not compel exercise of the discretionary power. The separate s 19(2) submission and finance-consultation requirements are not collapsed into this link. See `Section19MinisterRegulationDefinitionLink` and `Section19MinisterialRegulationMakerFacts` in `DomesticViolence/Instruments.lean`. Explicit positive and negative regressions passed in [run 51329373385](https://github.com/zharia/legal-za-domestic-violence-act).
