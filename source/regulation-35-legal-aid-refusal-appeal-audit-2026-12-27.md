# Regulation 35 — Legal Aid refusal appeal audit

**Date:** 27 December 2026  
**DVA instrument:** GN R.3289, GG 48428 (14 April 2023), Regulation 35.  
**Imported regulation:** GN R.745/2017, Legal Aid Regulation 34(1), GG 41005.  
**Procedural instrument:** Legal Aid Manual Version 7, effective 14 June 2023, §§3.5.1–3.5.4.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## 1. Source reconciliation

Legal Aid Regulation 34(1) gives an applicant whose legal-aid application has been refused a right of appeal according to the processes determined in the Manual. The current published Legal Aid Manual is Version 7. Its version table records Version 7 as published in Gazette 48429 on 14 April 2023 and implemented from 14 June 2023.

Manual Version 7 §§3.5.1–3.5.4 provides:
1. Appeal from a Head of Office refusal to the Provincial Executive (PE). The Head of Office informs the applicant of the right and reasons. Written grounds are submitted to the Head of Office, who forwards them with the application documents and comments to the PE.
2. Appeal from a PE refusal to the Chief Legal Executive (CLE) in civil matters (the National Operations Executive is the criminal-matter destination). The PE informs the applicant of the right and reasons. Written grounds are submitted to the PE, who forwards them with the application documents and comments to the CLE.
3. If the CLE refuses the second appeal, internal remedies are exhausted; there is no further internal appeal. The dissatisfied applicant may seek judicial relief, for example review.
4. The CLE gives reasons for the refusal.

Primary sources:
- [GN R.745/2017, Legal Aid Regulations, Regulation 34](https://legal-aid.co.za/wp-content/uploads/2020/04/Legal-Aid-South-Africa-Act-No.-39-of-2014-Regulations.pdf).
- [Legal Aid Manual Version 7, official Legal Aid SA PDF](https://legal-aid.co.za/wp-content/uploads/2023/05/Legal-Aid-Manual_VERSION-7_implementation-from-14-June-2023.pdf), version table p. 1 and appeal procedure §§3.5.1–3.5.4, printed pp. 28–29.
- [Legal Aid SA legal documents page](https://legal-aid.co.za/legal-aid-manual-and-regulations/), listing Manual Version 7 and the Regulations.

## 2. DVA civil-matter boundary

The model is deliberately scoped to civil DVA legal-aid applications. The second appeal destination is therefore the Chief Legal Executive, not the National Operations Executive. Legal Aid Regulation 34(2) imposes a separate notice duty in criminal matters concerning an application to court for legal representation at State expense under section 22 of the Act. That criminal-only notice is not imported as a duty in a civil DVA matter.

## 3. Formal model

Added `Regulation35LegalAidRefusalAppeal`, with distinct first- and second-tier stages. Each stage records:
- the exact case, applicant and refusal decision;
- the authority deciding the appeal (PE for the first tier; CLE for the second);
- notification of the appeal right and communication of refusal reasons;
- whether an appeal was actually lodged;
- written grounds and their evidence identity;
- the application-document bundle and forwarding event;
- the refusal authority's comments and forwarding event;
- the appeal decision and its identity;
- the prior unsuccessful appeal identity for the second tier;
- internal-remedy exhaustion and the absence of a further internal appeal after the CLE; and
- the availability of external judicial relief after a final refusal.

The process is linked to the same civil DVA application, case and applicant. Manual Version 7 is separately source-identified, including its version identity, Gazette identity and number (GG 48429), publication date (14 April 2023), implementation date (14 June 2023), section locator, source locator, origin and authenticity assessment. A regression rejects a substituted Gazette number.

## 4. Interpretive boundaries

- The right of appeal does not compel the applicant to appeal. A positive refusal-with-notice record with no appeal lodged is valid.
- Written grounds, application papers and refusal comments are required when an appeal is lodged; they are not fabricated when no appeal is lodged.
- The model does not invent an appeal time limit absent an express time limit in the cited Manual provisions.
- A first-tier refusal leaves the second internal appeal available; it does not mark internal remedies exhausted.
- A second-tier CLE refusal exhausts internal remedies and leaves judicial relief available. The model does not claim that judicial review has already been instituted.
- The criminal Regulation 34(2) section 22 notice is outside this civil DVA model.

## 5. Regression coverage

Positive:
- first-tier appeal from Head of Office to PE, with notice, reasons, written grounds, application papers, comments and an identified decision;
- second-tier appeal from PE to CLE after an identified unsuccessful first appeal;
- an applicant who does not lodge an appeal, while preserving the right and required notice.

Negative:
- substitution of a non-civil appeal authority for the CLE on the civil second tier;
- missing notice of appeal rights;
- missing application-document forwarding;
- second tier without a prior identified PE refusal;
- failure to mark internal remedies exhausted after an unsuccessful CLE appeal;
- inventing a further internal appeal beyond the CLE;
- denying the possibility of external judicial relief after the final refusal; and
- substituting a Manual version other than the source-identified Version 7.

## 6. Verification status

The semantics and positive/negative regressions are committed directly to `main`. Exact-head full CI, including patch checks, proof-hole scan, pinned Lean build and executable model inventory, is pending. No acceptance is claimed until the latest combined head passes.
