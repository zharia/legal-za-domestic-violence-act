# Section 5-to-6 prior evidence and section 4 affidavit submission continuity — 25 December 2026

**Scope:** Domestic Violence Act 116 of 1998, ss 4(7)(a)–(b), 5(1), 6(1A)(b) and 6(2)(b). Act 14 of 2021 ss 7 and 9 inserted the relevant substituted procedure. This increment remains within the Act itself; no delegated form or external statute is needed for the identity/stage links.

## Task 1 — preserve a section 5(1) evidence item into the section 6 hearing

The existing lifecycle model distinguished the s 5(1) initial-consideration stage from the s 6 hearing stage, and separately represented further evidence directed at the hearing. It did not yet bind a particular additional-evidence item received under s 5(1) to that same item when the court later considers previously received evidence at the s 6 hearing.

Added `Section6PriorEvidenceContinuityLink` in `DomesticViolence/FinalOrders.lean`. The link reuses the s 5(1) lifecycle record and, when the selected item is actually considered at the hearing, requires the same identity and the s 6 hearing stage. Joined wrappers cover both the s 6(1A) no-interim/non-appearance route and the s 6(2) opposed-hearing route. The wrappers retain each route's existing prior-evidence consideration condition and do not merge prior evidence with newly directed hearing evidence.

Regressions cover both positive routes, rejection of a substituted hearing item, and the inactive boundary where no s 5(1) additional evidence was received. The dormant case does not require a fabricated evidence item or impose stage identity conditions.

## Task 2 — preserve the complete set of supporting affidavits from capture to ordinary-route submission

The existing s 4(7)(a) capture inventory enumerates the application, each supporting affidavit and each prescribed-information record, with unique document identities. The s 4(7)(b) route link already correlated the captured application with the application submitted to court, but only represented supporting-affidavit submission with a Boolean flag.

Added `Section4SupportingAffidavitSubmissionIdentityLink` in `DomesticViolence/Application.lean`. On the ordinary s 4(1)(b)(i) route, the submitted supporting-affidavit identity list must be a permutation of the captured supporting-affidavit identity list. This checks the complete set without imposing an order-of-papers requirement. Omission, substitution and duplication therefore fail the permutation condition. The urgent direct s 4(1)(b)(ii) route retains s 4(7)(a) capture but does not activate the sibling s 4(7)(b) immediate-submission identity condition.

Regressions cover the projection, omitted/substituted affidavit rejection and urgent-route non-activation.

## Verification

Code commits:
- `b3af683c2eb4dd25afe9ddafe0cf7f44b04d84a8` — initial section 5-to-6 continuity model.
- `f04ecc93a40ea2eaecaab223805dbb7bcaa879cb` — corrected the activation condition so stage identity is required only when the selected s 5 item is actually considered at the hearing.
- `c84ff2c8bf465676362d994e6c25e05025d991f5` — section 5-to-6 regressions.
- `0394ce5f60db2c023597660ea8af45b3147cc96b` — section 4 affidavit submission identity model.
- `24900931046ddc8f01f6598b1bcc483faad31411` — section 4 route and omission/substitution regressions.

The first exact-head full CI for `24900931046ddc8f01f6598b1bcc483faad31411` was workflow [51675242674](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675242674); it passed the build but failed during executable inventory because two projection proofs were malformed. The proofs were corrected in code head `c1b62083e1c1bb651caaece514ba234387de0f83`. **Accepted:** exact-head full CI [51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813) passed all stages, including whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Boundaries and remaining work

These are model-level identity and lifecycle constraints. They do not prove real-world document completeness, actual submission, repository operation, authenticity, admissibility, truth, evidential weight or judicial findings. U-087 is resolved for the DVA statutory lifecycle represented by ss 4(6)–(7), 5(1) and 6(1A)/6(2): the source-supported application, affidavit, additional-evidence, receipt, record-inclusion and hearing-stage distinctions are represented and exact-head CI-verified. Authentication, admissibility and evidential weight are not additional elements created by these DVA provisions; they remain outside this Act-specific model unless a precise DVA source requires otherwise. U-082 remains open for document-universe assurance and the external s 6A repository/directive commencement and operation boundary. The wider A1/A2/A3 source and commencement gates remain open.


## Verification correction

The first exact-head workflow, [51675242674](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675242674), passed whitespace validation, proof-hole scan, Lake resolution and the full Lean build, but failed while compiling the executable model inventory. The log identified two malformed proof-term blocks in the new section 6 projection theorems (Lean parsed `exact` as an identifier because the term proof was missing `by`). Both proofs were corrected to tactic blocks in commit `c1b62083e1c1bb651caaece514ba234387de0f83`. The corrected exact-head workflow is [51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813); its result remains pending. No claim of acceptance is made until that workflow completes all stages.
