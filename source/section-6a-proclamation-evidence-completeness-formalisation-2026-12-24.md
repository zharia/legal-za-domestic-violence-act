> **Binding source-boundary correction — 30 December 2026:** This historical evidence note does not establish commencement. Proclamation R.117 and external notice-index searches are excluded by the DVA source mandate. Under Act 14/2021 s 28(1), s 6A's effective interval is unresolved; do not classify it as commenced or uncommenced from excluded material. Section 19A's publication commencement is the express s 28(2) exception.

> **OUT OF SCOPE — HISTORICAL ONLY (29 December 2026):** This document contains delegated-instrument, prescribed-form, directive, National Instruction, proclamation or external operational-source material excluded by `docs/DVA_SCOPE_MANDATE.md`. It is retained solely for historical provenance. It is not a source of DVA law, a DVA formalisation deliverable, an active-core dependency or a completion blocker. Do not use its external content or proclamation-derived dates to ground active DVA predicates. The controlling permitted-text version record is `source/dva-provision-version-interval-register.md`.

# Section 6A proclamation-evidence completeness formalisation — 24 December 2026

**Checklist anchor:** A3 — commencement audit  
**DVA provision:** section 6A, inserted by Act 14 of 2021 section 12; Act 14 section 28; the excluded commencement proclamation.  
**Status:** exact-head full CI passed on 24 December 2026.

## Source and legal boundary

Act 14 of 2021 section 28(2) separately commenced DVA section 19A on publication, 28 January 2022. The permitted Act text makes general commencement proclamation-dependent under s 28(1) and does not itself state the effective date of s 6A. The excluded proclamation is not used to infer either commencement or non-commencement. External notice-index and government landing-page observations are retained only as historical discovery notes and are not used to establish the s 6A commencement status. The Justice consolidation's update boundary is a comparison-text property, not a commencement authority.

This is a bounded official-source review. The absence of an entry in the reviewed index is not proof that no later proclamation exists outside that index or its displayed date range. No commencement date is inferred.

## Defect identified

The previous Lean function treated every `some Section6AProclamationEvidence` value as sufficient to commence section 6A. The evidence structure contained five fields, but the status function did not check that any field was populated. An empty or partial record could therefore change the legal state.

## Formalisation change

`DomesticViolence/Repository.lean` now defines executable Boolean predicate `Section6AProclamationEvidenceComplete`, requiring non-empty values for all five statutory evidence locators:

1. proclamation notice number;
2. Government Gazette number;
3. Gazette publication date;
4. express section 6A commencement date; and
5. official Gazette source.

`section6AStatusFromEvidence` now returns `commenced` only where that completeness predicate is true. Missing or incomplete evidence leaves the status `awaitingPresidentialProclamation`.

`DomesticViolence/Verification.lean` adds negative regressions for (a) a record without an official Gazette source and (b) a record without an express commencement date. The existing no-evidence regression remains.

## Limits

Non-empty fields are a minimum structural completeness gate, not authentication. The predicate does not prove that the cited notice is genuinely presidential, that it was duly published, or that it expressly commences section 6A. Those remain source-review requirements. The date fields remain source locators represented as strings; this increment does not add date parsing or chronology validation. It does not establish administrator appointment, final section 6A(3) directives, repository deployment, production acceptance, or authorised access categories.

## Code and verification

- Model change: `391c4d6d41c29cefb9303907f70847e32415ecf2`.
- Regression additions and compatibility update: `d28c6f7bb874b1aacbf69b9c8ad2feb2d0d9e65e`.
- First CI attempt [51611747521](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51611747521) exposed the missing decidability instance because the completeness predicate was expressed as a proposition. It was not accepted.
- Second CI attempt [51611943866](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51611943866) built the model but found one stale Verification.lean reference to the removed permissive theorem. That reference was updated to require the completeness proof.
- Corrected exact-head full CI [51612370815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51612370815), run 4856, passed: whitespace check, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

This increment hardens the A3 evidence gate only. A1 remains the earliest incomplete controlling checklist gate; no A1 or whole-Act closure is claimed.
