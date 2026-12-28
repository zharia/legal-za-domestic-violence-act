# DVA sections 6(1A)(b) and 6(2)(b) — further evidence record requirement — 28 December 2026

## Statutory requirement

Section 6(1A)(b) requires further affidavits or oral evidence directed by the court and adduced during the hearing to form part of the record of proceedings. Section 6(2)(b) imposes the same record requirement for further affidavits or oral evidence directed during the opposed hearing.

## Act-only implementation

Added `DVASection6HearingEvidenceRecordLinked` in `DVAActOnly/Section6CaptureLifecycle.lean`.

The model maps the three existing final-order routes to the relevant subsection: s 6(1) has no further-evidence record requirement; s 6(1A) and s 6(2) require any further evidence that is adduced to have been directed, considered and included in the proceedings record. The link preserves respondent identity with the existing final-order facts.

## Regression coverage

- Positive: s 6(1A) further evidence is directed, adduced, considered and included in the record.
- Negative: adduced further evidence omitted from the record.
- Negative: respondent identity substituted.

## Scope boundary

Only DVA ss 6(1A)(b) and 6(2)(b), linked to the existing DVA s 6 final-order routes and section 1 respondent definitions, are modelled. No regulations, prescribed forms or external evidence rules are imported.

## Verification

Code heads: `5ec8a2723355a7e743a27265a80dba5530681329` (initial record model) and `a85577032f5e77c3bd36baf824c3bd38c0980522` (implication syntax correction). Exact-head full CI [52368314457](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52368314457) is in progress; acceptance remains pending all gates, including executable model inventory.