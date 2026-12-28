# DVA section 1(1) "peace officer" — Act-only formalisation — 28 December 2026

## Enacted wording and hierarchy

The definition reads: "peace officer" means a peace officer as defined in section 1 of the Criminal Procedure Act, 1977 (Act No. 51 of 1977).

The source hierarchy is one retained, unnumbered definition parent, with no labelled child paragraphs. The original Act's section 1(xxii) definition is retained by Act 14 of 2021, section 2, without substantive amendment. The exact source and hierarchy are recorded in `source/b1-primary-source-reconciliation-section-1-peace-officer-2026-12-25.md`.

## DVA-only formalisation

Added `DVAActOnly/PeaceOfficer.lean`, integrated into `DomesticViolenceActCore` and the executable inventory.

The model carries:
- the identity of the person whose status is asserted; and
- one opaque qualification proposition representing the DVA's express reference to CPA section 1.

The qualification is intentionally uninterpreted. No CPA definition, appointment category, amendment, evidentiary rule or operational procedure is imported or formalised.

## DVA consumer boundary

The repository has separate existing work on DVA peace-officer use in sections 3, 5, 6, 7, 13, 18B and the DVA Schedule. Those consumer records are not a substitute for this isolated DVA-only definition module. Consumer-by-consumer identity linkage in the Act-only core remains a distinct follow-on audit; this increment does not claim it is complete.

## Regression coverage

Positive and negative examples verify that the DVA definition is exactly the opaque referenced qualification and adds no independent criterion.

## Verification

Core integration and executable inventory are committed. Exact-head full CI is pending.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore` and exposed by the executable inventory. Exact-head full CI [52192143066](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52192143066) passed at `7427abb0485be61cbe188485285f23039f3146f3`, including whitespace validation, proof-hole scan, Lake resolution, complete DVA-only Lean build and executable inventory.
