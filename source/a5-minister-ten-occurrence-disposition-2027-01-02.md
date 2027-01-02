# A5 — Minister ten-occurrence disposition (U-301)

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53302920232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53302920232) passed  
**Source:** current consolidated DVA comparison transcription; exact term occurrences reconciled to Act-only consumer modules.

## Literal occurrence inventory

| Line | DVA provision | Disposition |
|---:|---|---|
| 456 | s 1(1) | Definition of Minister: Cabinet member responsible for administration of justice. |
| 629 | s 2A(1) | Designation of an additional functionary by Gazette notice. |
| 1206 | s 5B(9) | Reasonable compensation tariffs for electronic communications service providers. |
| 1715 | s 9(3)(b)(i) | Gazette-determined value threshold relevant to weapon forfeiture. |
| 1956 | s 18(2) | Consultation in prosecution-policy determination; external NDPP qualification remains opaque. |
| 2008 | s 18A(2) | Submission of clerk directives to Parliament. |
| 2070 | s 19(1) | Discretionary regulation-making power. |
| 2087 | s 19(1)(e) | Residual regulation subject matter; not a second regulation-making power. |
| 2122 | s 19A(2)(a) | Submission of necessary/required regulations to Parliament within the statutory period. |
| 2127 | s 19A(2)(b) | Failure-and-reasons reporting where the submission duty is not met. |

**Count:** 10/10 literal occurrences classified: one definition and nine operative occurrences. The two s 19(1) occurrences are separate textual limbs within the same regulation-making provision; the two s 19A(2) occurrences encode distinct submission and failure-reporting duties. A timely failure report does not cure late submission.

## Act-only model and boundary

The operative consumers are represented in `DVAActOnly/Minister.lean`, `DVAActOnly/MinisterConsumers.lean`, `DVAActOnly/Section2AMinisterDesignationLink.lean`, `DVAActOnly/Section19AParliamentaryDeadlines.lean` and the related active-core projections. External NDPP qualification, Gazette notice content, tariff values/determinations, prosecution policy/directives and regulation contents remain opaque. No external enactment or delegated instrument is imported as substantive DVA law.

## Verification

Implementation head `3f2dc781afb837beecd9dca10f8b78e79c11e4f8` passed exact-head full CI [53298290000](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53298290000), including the DVA-only boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. U-301 implementation is accepted. Documentation-synchronised acceptance requires the current documentation head to pass the same full workflow.

## Limits

This is a bounded occurrence-disposition result, not global A5 closure. The 52-term candidate inventory remains distinct from exhaustive per-occurrence consumer, proof/test and reverse-declaration closure; source/effective-interval reconciliation and independent legal review remain separate gates.
