# DVA section 4A(9)(b) — monitoring application and service-document capture — 28 December 2026

## Statutory requirement

Section 4A(9)(b) requires capture of the monitoring application, monitoring notice, returns of service on the respondent and station commander, and other prescribed information in the integrated electronic repository.

## Act-only implementation

Extended `DVAActOnly/Section4CaptureLifecycle.lean` with `DVASection4ACaptureLifecycleCompliant`.

The model:
- binds the monitoring-application capture to its application identity and DVA section 4A lodgement route;
- separately enumerates monitoring notices, respondent returns and station-commander returns;
- requires each category's capture records to match the corresponding document identity inventory;
- requires one DVA-defined clerk and one DVA-qualified repository across the complete set;
- represents other prescribed information as opaque identities with explicit inventory-completeness evidence; and
- rejects duplicate identities across the application and all document categories.

The module does not import the contents of prescribed information, regulations, directives or external statutes. It does not assert actual repository operation or commencement of the section 6A directive dependency.

## Regression coverage

- Positive: application, notice, both distinct service-return classes and opaque prescribed information captured by the same clerk in the same repository.
- Negative: a respondent return is supplied as the station-commander return.
- Negative: prescribed information reuses the application identity.

## Verification

Code commit: `94228c4b34374a94e818f4f831439cd74ae3bf80`. Exact-head full CI [52344386961](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52344386961) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
