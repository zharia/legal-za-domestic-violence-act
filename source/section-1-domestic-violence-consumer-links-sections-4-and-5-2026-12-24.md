# Section 1 complainant and domestic-violence forms — section 4 / section 5 consumer links

**Date:** 24 December 2026  
**Scope:** bounded A5 consumer increment for DVA ss 1(1), 4(1) and 5(2). This note reuses the existing source collation and definition audits; it does not claim fresh Gazette page-image inspection or full Act-wide use closure.

## 1. Legal distinction preserved

The section 1 definition of “complainant” requires the principal complainant to have been or allegedly been subjected to domestic violence. Section 4(1) allows a complainant to apply. The applicant's status therefore depends on an allegation concerning the same principal complainant and domestic-relationship parties; it is not a final finding that domestic violence occurred.

Section 5(2) uses a different evidential standard: prima facie evidence that the respondent committed or is committing domestic violence, plus the separate findings that the complainant suffers or may suffer harm as a result and that an order is immediately necessary to protect against that harm. The section 5(2) prima facie limb must not be silently replaced by a final proof of every constituent definition fact. Nor may the separate harm and immediate-necessity limbs be folded into the section 1 umbrella definition.

## 2. Section 4(1): complainant status joined to a typed allegation

Added `Section4ComplainantAllegationLink` and `Section4ComplainantAllegationLinkedCompliant` in `DomesticViolence/Application.lean`.

The wrapper composes the existing section 4 application and complainant-definition link with an `Allegation` record. It requires:
- the allegation's complainant and respondent to match the principal relationship parties;
- the alleged act's target to be the principal complainant;
- the alleged form to be a member of the statutory `violenceForms` inventory;
- the allegation-support proposition to be the same proposition consumed by the complainant-definition assessment; and
- the actor to be the respondent personally, or a third party linked through the statutory `RespondentAttributed` alternatives.

This is an allegation-stage link. It does not demand a final finding, balance-of-probabilities proof, or proof that every constituent form predicate is finally established.

## 3. Section 5(2): typed prima facie domestic-violence evidence

Added `Section5InterimDomesticViolenceEvidenceLink` and `Section5InterimDomesticViolenceEvidenceLinkedCompliant` in `DomesticViolence/InterimOrders.lean`.

The wrapper binds the classified incident, form evidence, complainant identity and respondent attribution to the prima facie proposition in `Section5InterimThresholdFacts`. The incident target must be the complainant, the classification form must match the typed form evidence, and the actor must be the respondent or a properly attributed third party.

The prima facie proposition is equivalent to supplied prima facie evidence of the **complete selected constituent form**, including any qualifier internal to that form. The harm/reasonable-belief phrase in section 1 belongs to residual paragraph (j) only; it is not a separate condition for forms (a)–(i). The link does **not** require `formEvidence.qualifies` as a final merits finding. Section 5(2)(b)'s complainant-harm and immediate-necessity requirements remain independent and cumulative.

The model does not authenticate the evidence, decide whether it is admissible, or make the court's prima facie assessment. The evidence and assessment propositions remain inputs.

## 4. Regressions

Added executable examples in `DomesticViolence/Verification.lean`:
- positive section 4 direct-respondent allegation with same-party binding;
- rejection of an allegation whose target is not the principal complainant;
- positive section 4 third-party attribution with the actor outsider and respondent-link conditions satisfied;
- positive section 5 direct-respondent prima facie evidence link;
- rejection of a section 5 classification directed at someone other than the complainant;
- rejection of an unattributed third-party actor;
- positive section 5 third-party attribution through the statutory procurement / aiding alternatives; and
- positive controlling-behaviour form mapping with no listed example, preserving the inclusive “includes” wording.

## 5. Remaining limits

- The current increment tests direct-respondent and un-attributed-third-party boundaries; a positive third-party-attribution fixture should also be added before treating that branch as fully exercised.
- The 16-form composition remains a definition-level model; provision-specific consumers beyond the bounded s 4 and s 5 links remain part of the 52-term A5 audit.
- The selected constituent-form requirements remain distinct from s 5(2)(b)'s separate complainant-harm finding; paragraph (j)'s own threshold is internal to that residual form.
- The model's person and incident identifiers are correlation tokens, not proof of real-world identity or event occurrence.
- A1 source authority, A3 commencement and independent legal review remain open.

The first integrated code head exposed two missing simplification unfoldings for the violence-form inventory and form mapping; these were corrected. The unused proof argument in the section 5 threshold theorem was also removed. Positive third-party fixtures for both section 4 and section 5, plus the controlling-behaviour no-example case, were then added. Exact-head full CI passed for code head `42b8c94c00548adf21a32043045249a7afda2fa4` in [run 51656930600](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51656930600), including the full Lean build and executable model inventory. Two further regressions were then added: the section 4 child-in-care applicant route (with the alleged act still directed at the principal complainant) and a section 5 boundary showing that the typed prima facie link does not itself satisfy the separate harm / immediate-necessity limbs. The expanded code head `1438c95f6ed2ba375e90d43af35790d68cc96413` passed exact-head full CI in [run 51657087659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51657087659), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## 25 December 2026 correction — residual paragraph (j) only

The original version of this note incorrectly described the s 1 harm/reasonable-belief phrase as a separate section-wide condition. The enacted syntax places it within paragraph (j). `Section5InterimDomesticViolenceEvidenceLink` now binds prima facie evidence of the complete selected constituent form without a global harm field. The separate s 5(2)(b) harm and immediate-necessity limbs remain. See `source/section-5-2-prima-facie-domestic-violence-definition-boundary-2026-12-25.md`; exact-head full CI for the correction passed in run 51766164181.
