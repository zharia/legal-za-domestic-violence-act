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

The prima facie proposition is explicitly equivalent to the supplied prima facie evidence of (i) the constituent form and (ii) the section 1 umbrella harm/reasonable-belief condition. The link does **not** require `formEvidence.qualifies` as a final merits finding. The separate section 5(2) harm and immediate-necessity requirements remain independent and cumulative.

The model does not authenticate the evidence, decide whether it is admissible, or make the court's prima facie assessment. The evidence and assessment propositions remain inputs.

## 4. Regressions

Added executable examples in `DomesticViolence/Verification.lean`:
- positive section 4 direct-respondent allegation with same-party binding;
- rejection of an allegation whose target is not the principal complainant;
- positive section 5 direct-respondent prima facie evidence link;
- rejection of a section 5 classification directed at someone other than the complainant; and
- rejection of an unattributed third-party actor.

## 5. Remaining limits

- The current increment tests direct-respondent and un-attributed-third-party boundaries; a positive third-party-attribution fixture should also be added before treating that branch as fully exercised.
- The 16-form composition remains a definition-level model; provision-specific consumers beyond the bounded s 4 and s 5 links remain part of the 52-term A5 audit.
- The definition of “domestic violence” and its harm basis remain distinct from s 5(2)'s separate harm finding.
- The model's person and incident identifiers are correlation tokens, not proof of real-world identity or event occurrence.
- A1 source authority, A3 commencement and independent legal review remain open.

Exact-head CI for the code tranche must pass the full Lean build and executable model inventory before this increment is accepted.
