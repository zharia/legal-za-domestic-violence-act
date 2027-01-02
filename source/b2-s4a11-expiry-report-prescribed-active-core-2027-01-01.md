# Section 4A(11) expiry-report prescribed link exposed in the active core

**Date:** 1 January 2027  
**Batch:** 16C / 16F — reporting integrity  
**Issue:** U-212  
**Status:** ACCEPTED — exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed at `a38450628ebb5b87d53c54f7f6c5254933491b82`, including the 408-target Lean build and executable model inventory.

## Finding

The section 4A(11) expiry-report model already required the report's prescribed information and prescribed manner to be supported by separate section 1 prescribed-use evidence records, both bound to the same report identity. The active core exposed the expiry-report notice/clerk lifecycle but did not expose the composed prescribed-information/manner link.

## Correction

Added `act_only_core_s4a_11_expiry_report_uses_prescribed_information_and_manner` to `DomesticViolenceActCore.lean`. The projection exposes the existing `DVASection4AExpiryReportPrescribedLinked` predicate unchanged, including:

- the compliant expiry report and its same-notice/expired-period lifecycle;
- the section 1 prescribed-information use-site bound to the report identity; and
- the section 1 prescribed-manner use-site bound to the same report identity.

Existing negative theorems reject a wrong information use-site, wrong information event, wrong manner event and wrong manner matter. No prescribed instrument content or external rule is imported.

## Implementation

Code commit: `976908f0088c905f23b43082224beac252dcfccf`.

Exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed the DVA-only import boundary, whitespace, proof-shortcut scan, pinned Lean/Lake resolution, full 408-target build and executable model inventory.

## Remaining work

This is a bounded active-core reporting/traceability correction. It does not close the wider section 2/2A/2B/4A reporting chronology review, Batch 16A–16F global acceptance, U-157 substantive assurance or the independent legal/commencement/reviewer gates.
