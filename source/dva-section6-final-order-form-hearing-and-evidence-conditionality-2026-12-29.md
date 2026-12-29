# Section 6 final-order form, hearing and further-evidence conditionality — 29 December 2026

## Source obligations

The Act requires final protection orders in the prescribed form under s 6(1), s 6(1A) and s 6(4). Section 6(1A) also directs the court to proceed to hear the matter when the respondent does not appear on the s 5(4) return date. Sections 6(1A)(b) and 6(2)(b) concern further affidavits or oral evidence as the court may direct; where such evidence is adduced, it must be considered and form part of the proceedings record. Further evidence is not mandatory in every hearing.

## Corrections

1. DVASection6FinalProtectionOrderCompliant now requires both issuance and the prescribed-form condition for every final-order route represented (s 6(1), s 6(1A), and s 6(2)/(4)). The form remains an abstract statutory condition; no prescribed form text or external instrument was imported. A general theorem rejects compliance where the order is not in the prescribed form.
2. The s 6(1A) absent-respondent route now requires hearingCompleted. The s 6(1) absent-respondent route remains unchanged and does not acquire a hearing condition.
3. The s 6(1A) and s 6(2) final-order routes now make further-evidence direction and consideration conditional on evidence actually being adduced. They do not require further evidence to be directed or adduced in every case.
4. DVASection6HearingEvidenceRecordLinked now joins the direction/adduction flags to the final-order facts. If further evidence is adduced, the link requires it to have been directed, considered and included in the proceedings record. The s 6(1) route remains expressly not applicable to this further-evidence lifecycle.
5. Added a positive regression for an s 6(1A) hearing where no further evidence is adduced, alongside the existing positive/negative evidence-record and identity regressions. Updated the s 17(3) / Act-only capture fixture to state that the final order is in prescribed form.

## Verification

Accepted code head: e551e7f4f569110e3cb8513748c83eee430c7d90.

Exact-head full CI [52608806774](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52608806774) passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build, executable model inventory and cleanup.

This is a bounded s 6 correction. It does not close complete s 6 source/version/semantic review, all s 6(5)–(6) lifecycle review, or Stage 1.
