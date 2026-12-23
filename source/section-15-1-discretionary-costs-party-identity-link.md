# Section 15(1) discretionary costs — party identity link

**Date:** 23 December 2026  
**Branch:** `main`  
**Status:** Implemented; exact-head Lean CI pending at time of this record.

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
Exact-head Lean CI: [run 51422825116](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422825116), queued when this note was written. No passing result is claimed until that run completes.
