# DVA section 6A — Act-only repository governance formalisation

**Date:** 28 December 2026  
**Principal Act provision:** DVA s 6A, inserted by Domestic Violence Amendment Act 14 of 2021, s 12  
**Primary source:** Act 14 of 2021, Government Gazette 45824, 28 January 2022, printed folios 42–44  
**Scope:** The text of DVA s 6A only. No proclamation, external statute, directive instrument, regulation, policy or technical specification is formalised.

## Primary-source reconciliation

The official signed English text of Act 14 of 2021, s 12, inserts DVA s 6A with this statutory structure:

- **s 6A(1):** the Director-General must develop, establish and maintain the integrated electronic repository for domestic violence protection orders.
- **s 6A(2)(a):** the Director-General must appoint or designate a fit and proper person as administrator, with due regard to relevant expertise, experience, conscientiousness and integrity.
- **s 6A(2)(b)(i)–(iv):** the administrator must carry out the repository's administrative duties; manage and exercise administrative control over it; ensure compliance with directives issued under subsection (3); and be accountable to the Director-General for the relevant statutory powers, functions and duties.
- **s 6A(3):** in achieving subsection (1)'s objectives, the Director-General must issue directives in consultation with the administrator and the Information Regulator.

The source text lists the subject areas for those directives in paragraphs (a)–(j). This model does not reproduce, prescribe, interpret or test the content of any directive or its technical specifications. The consultation and issuance obligation is represented as a single statutory duty with the subject-matter compliance left opaque.

The DVA identifies the Director-General by the section 1 definition. The Information Regulator is represented only by an opaque identity and consultation fact; the external statute named in s 6A(3) is not imported.

## Lean implementation

Added `DVAActOnly/Section6ARepositoryGovernance.lean` and imported it into `DomesticViolenceActCore.lean`.

The module formalises:
1. the Director-General's three cumulative repository duties under s 6A(1);
2. appointment/designation as alternative modes, actual appointment/designation, fitness and propriety, and due regard to each of the four named criteria under s 6A(2)(a);
3. all four administrator duties under s 6A(2)(b)(i)–(iv);
4. the Director-General's directive-issuance duty and consultation with both the same appointed administrator and an opaque Information Regulator identity under s 6A(3);
5. continuity of the administrator identity across appointment, administrator duties and consultation.

The commencement state is an opaque input with `notOperative` and `operative` alternatives. No proclamation record, commencement instrument or external commencement evidence is modelled. While not operative, the section 6A implementation duty predicate is inactive; when operative, all statutory duties and identity joins are required. This does not assert a commencement date or authenticate an implementation event.

Positive, negative and boundary regressions cover the complete operative route, inactive status, missing repository maintenance, missing appointment, mismatched administrator identity, mismatched consultation identity and missing Information Regulator consultation.

## Scope exclusions

- No actual directive, directive content, subject-area implementation, technical specification or repository procedure is modelled.
- No regulation, prescribed form, policy, external statute or Information Regulator statutory powers are imported.
- No external proclamation or other commencement instrument is modelled.
- The section 1 integrated-repository definition is now explicitly linked to the s 6A(1) repository duty: the same repository identity is required, its domestic-violence-protection-order purpose is preserved, and the definition's s 6A-establishment condition is logically aligned with the s 6A establishment fact.

## Verification

Implementation commits: `b7940134205f8d281685ced97f0b3a3e570b27b2`, `5499097ce6122e53d2fd85900dbb3c632d731a94`, `28894f1034174f1f74b96a5f8de6d59e0f756fab`, `0a9cb4264b3141e5073059a7a55b24a37bbd570d`, `fff1754da2c4aaf2377bbb310d1a2596bcf37e56`.  
Core integration commits: `8a170c9c6235b41f2e49023ba5987bc9210bc028`, `ee900ff5aa9e97bf9d2007cda2ccb37f857828dd`, `ed91ad6acb1b3596fdf9e58358855b05cbe10a96`.  
The initial standalone module run [52288898052](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52288898052) passed before the section 1 repository identity join. Subsequent runs exposed conjunction projection errors and a fixture-unfolding omission; these were corrected. Exact-head full CI [52289466526](${run}) passed at code head `fff1754da2c4aaf2377bbb310d1a2596bcf37e56`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

Act 14 of 2021, s 12, official signed English text, GG 45824, printed folios 42–44: https://www.justice.gov.za/legislation/acts/2021-014.pdf (section insertion at printed folios 42–44).


## 1 January 2027 — implementation coverage correction

A review of the active DVA-only module found that the ten s 6A(3)(a)–(j) directive subjects were represented only by an opaque issuance proposition, notwithstanding the source hierarchy's complete ten-subject inventory. This gap is corrected: all ten subjects now have typed constructors and a required-subject list; compliance requires complete, duplicate-free coverage in addition to actual issuance and both statutory consultations. Capture (i) and secure retention/subsequent production (h) are distinct. Added positive/negative regressions for complete, missing-capture, missing-retention and duplicate coverage.

Exact-head full CI passed at `544cd69e126b3f653aa3c720dcae4b5a746c1982` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53055025068)). U-141 is closed for implementation and executable verification. The separate s 28(1) commencement interval remains unresolved; this does not assert actual appointment or an operational repository.
