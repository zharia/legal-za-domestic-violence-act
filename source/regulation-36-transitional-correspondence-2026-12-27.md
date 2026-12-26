# Regulation 36 — repeal and transitional correspondence

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, RG 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), Regulation 36(1)–(2), printed p. 22.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Enacted rule

Regulation 36(1) repeals the regulations published under GN R.1311 of 5 November 1999. Regulation 36(2) preserves an act done under a provision of those repealed regulations only where that act could have been done under a corresponding provision of the 2022 Regulations; in that event it is regarded as having been done under the corresponding new provision.

The correspondence condition is substantive. Repeal alone does not make every prior act transferable, and a deemed continuation must identify the corresponding new provision.

## Model refinement

The existing `Regulation36Transitional` predicate retains the instrument-level repeal and preservation rule. The event-level `Regulation36TransitionalActLink` binds the prior act and repealed provision to a corresponding new provision when the act qualifies.

The predicate now also closes the negative branch: where the prior act could not have been done under a corresponding new provision, the model rejects a claimed corresponding provision, an attached new-provision identity, or deemed continuation. The positive branch continues to require a positive corresponding-provision identity and deemed treatment.

## Verification

Positive regression: a prior act under an identified repealed provision is carried to an identified corresponding new provision.

Negative regressions reject:
- a qualifying prior act omitted from deemed continuation;
- a qualifying prior act without an identified corresponding new provision;
- a prior act outside the correspondence condition that nevertheless claims a corresponding new provision; and
- deemed continuation where the correspondence condition is false.

The model does not itself decide whether a real-world prior act could legally have been done under a corresponding new provision. That is a source-and-fact classification requiring legal analysis. The model enforces the consequence once that classification is supplied.

Exact-head pinned Lean CI, including executable model inventory, is pending. This is a bounded transitional-rule refinement, not closure of A1 or the DVA as a whole.


### Regulation 36 proof-structure correction — 27 December 2026

The first negative-branch edit had a mismatched grouping boundary in the nested implication. The branch conditions have been factored into the named `Regulation36CorrespondenceCompliant` predicate, preserving the positive and negative semantics while making the proof obligation explicit. The syntax-failure run 52018235485 remains in Actions history. Corrected semantics head `527d3b96ace43aba00fcb45b2877d720ed5621de` passed the pinned Lean build; executable model inventory is still running in run 52018518010. The subsequent verification-file unfolding update is being checked separately.


### Regulation 36 documentary correspondence assessment — 27 December 2026

Added `Regulation36CorrespondenceSourceEvidence` and `Regulation36CorrespondenceSourceEvidenceLinked`. A prior act can now be connected to its evidence document/artifact, the repealed 1999 instrument and cited provision, the 2022 replacement instrument and cited provision, and a distinct correspondence-assessment document/artifact. The model requires source locators, source-origin and authenticity-assessment assertions for each instrument and evidence record, a recorded comparison rationale, and an explicit assertion that the assessment conclusion matches the classification used by the transitional rule. The source packet is valid only for an act actually performed under the repealed regulations. Positive and negative regressions cover a complete assessment, mismatched assessment conclusion, missing new-instrument authenticity assessment, wrong repealed provision, missing repeal-source locator and a source packet attached to an act outside the repealed regime.

The legal correspondence conclusion remains an externally reviewable classification; the formalisation checks that its documentary basis and identity links are present and internally consistent. It does not mechanically decide whether the prior act could legally have been done under the new provision. Exact-head CI pending.


### Regression tactic correction — 27 December 2026

The first source-evidence fixtures used `by decide` over predicates containing proposition-valued evidence assertions. Lean correctly rejected synthesis of `Decidable` for those opaque proposition fields; this was a verification tactic issue, not a model-build failure. The fixtures now explicitly unfold the source-link and transitional predicates with `simp`. Failed inventory runs 52022814656, 52022858926, 52022952352, 52023000021, 52023149160 and 52023188812 remain visible in Actions history. Corrected code head `6127936b289085fe16ea17dddb7118f58f286e9e` is under pinned Lean and executable-inventory verification in run 52023346250.


### Exact-head CI acceptance — Regulation 36 and 37 source evidence — 27 December 2026

The combined Regulation 36 correspondence-source model and Regulation 37 commencement-source model passed the pinned Lean build, proof-hole scan and executable model inventory at code head `6127936b289085fe16ea17dddb7118f58f286e9e` in [CI run 52023346250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52023346250). The failed intermediate inventory runs are retained and documented above. This acceptance verifies the Lean implementation and regression inventory, not the external authenticity of source artifacts or the legal correctness of a supplied Regulation 36 correspondence classification.
