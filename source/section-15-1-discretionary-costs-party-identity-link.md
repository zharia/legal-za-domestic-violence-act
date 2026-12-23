# Section 15(1) discretionary costs — party identity link

**Date:** 23 December 2026  
**Branch:** `main`  
**Status:** Implemented; included in successful exact-head Lean CI run [51424260633](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51424260633), against main/code head `dc0172f7a271eb1d2675cc1d71d848a068ab6273`. Earlier CI failures were caused by a separate s 13(2) beneficiary proof; the corrected proof passed in this exact-head run. This does not close all of s 15 or resolve U-076.nted; exact-head Lean CI pending at time of this record.

## Statutory rule modelled

Section 15(1) permits a court, where it is satisfied that a party has acted frivolously, vexatiously or unreasonably, to make an appropriate costs order against that party. The existing model already represents the three alternative conduct grounds and requires the conclusion to be a court determination. The new identity link closes a separate relational gap: the party against whom the discretionary costs order is made must be the same party whose conduct was assessed.

## Lean changes

- `Section15DiscretionaryCostsPartyLink` records the discretionary-cost facts, the assessed party identity and the costs-order target.
- `Section15DiscretionaryCostsPartyLinkedPermitted` retains the existing statutory conduct gateway and requires the order target to equal the assessed party when the order is made.
- `section15_discretionary_costs_target_assessed_party` proves the identity consequence.
- Verification regressions prove the positive projection and reject a substituted/mismatched costs-order target.

The change does **not** turn the evidence-record sufficiency fields into additional statutory elements. The section 15(1) model continues to distinguish the court's statutory satisfaction from the repository's separate auditability of evidence and reasons.

## Limits

This is one relational refinement to section 15(1), not complete formalisation of section 15 or the Act. It does not decide the content of “appropriate” costs, quantify costs, determine taxation/assessment procedure, or resolve the separately recorded s 15(2) cross-reference anomaly concerning ss 5B(6) and 5B(7). Those matters remain open for source/legal review and further modelling.

## Verification

Code commit: `a31dcb71f39e5db921862fd12171e6868bb2e582`  
Regression commit: `b4590a82c2cf92b97e9b0baa6dbfea32345ee23d`  
Exact-head Lean CI run [51422825116](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422825116) exposed a pre-existing section 13(2) verification proof that had not introduced the implication premise before constructing its consequent. I corrected that proof in commit `20bec0b125b1d67a863a12509c61c81af956de65`; retry run [51423083872](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51423083872) was queued at the time of this update. No passing result is claimed until the retry completes.
