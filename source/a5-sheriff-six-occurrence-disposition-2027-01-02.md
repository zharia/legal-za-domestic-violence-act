# A5 — sheriff six-occurrence disposition (U-304)

**Date:** 2 January 2027  
**Status:** source-first occurrence classification complete; documentation-synchronised exact-head full CI [53302920232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53302920232) passed  
**Scope:** all literal “sheriff” occurrences in the current consolidated DVA comparison transcription and their DVA-only service consumers.

## Source count and disposition

The current literal-occurrence index reports six hits:

| Transcription line | Statutory location | Disposition |
|---:|---|---|
| 553 | s 1(1), “sheriff” definition | Defined-term occurrence. |
| 554 | s 1(1), Sheriffs Act appointment reference | External qualification reference; remains opaque. |
| 554 | s 1(1), acting-sheriff appointment reference | External qualification reference; remains opaque. |
| 955 | s 5(3)(a) | Interim-order packet service actor alternative. |
| 1390 | s 6(5)(a)–(b) | Final-order service actor alternative. |
| 1835 | s 13(1)(a)–(b) | Ordinary service actor alternative, including shared-residence branches through the common service predicate. |

**Count:** 6/6 literal hits classified: three definition/qualification references and three operative service provisions. The three operative section groups are not inflated into every repeated use of the common service predicate.

## Existing DVA-only implementation

DVAActOnly/Definitions.lean defines DVASection1SheriffQualificationFacts and DVASection1SheriffQualifies. The two statutory appointment alternatives remain opaque propositions: appointment under Sheriffs Act s 2(1), OR acting-sheriff appointment under s 5(1). No Sheriffs Act text is imported.

The service actor predicates in DVAActOnly/ClerkConsumersSections5And6.lean and DVAActOnly/ClerkConsumersSections7To13.lean bind the sheriff qualification evidence to the selected actor's identity. Positive appointed-sheriff and acting-sheriff examples and negative unappointed/non-acting and wrong-identity cases are recorded in the existing service-consumer implementation history. The s 5/s 6 court-identification condition is retained for peace officers and is not incorrectly transferred to the sheriff route; s 13 remains governed by its own actor conditions.

## Verification boundary

The current main head c534b48efbb14d326c8d583cdf1bbb9c27b4ea41 passed full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including the full Lean build and executable model inventory. This confirms the current code base containing the sheriff predicates and service consumers. The new U-304 source/audit documentation requires its own exact-head CI before the documentation increment is accepted.

## Limits

U-304 closes this six-hit sheriff occurrence-disposition slice only. It does not close every possible A5 consumer of the 52 terms, Stage 1 semantic/version/proof/test acceptance for 720 mapped units, Batch 16 global assurance, external Sheriffs Act qualification, commencement/source holds or independent legal review.
