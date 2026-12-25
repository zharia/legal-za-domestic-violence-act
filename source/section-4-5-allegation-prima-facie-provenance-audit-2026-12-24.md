# Sections 4 and 5 — allegation, evidence provenance and judicial assessment audit

**Review date:** 24 December 2026  
**Issue:** U-087  
**Anchors:** DVA ss 4(1), 4(6)–(7), 5(1)–(2); s 1 definitions “complainant” and “domestic violence”.  
**Model increment already verified:** `Section4ComplainantAllegationLink` and `Section5InterimDomesticViolenceEvidenceLink`; exact-head full CI run [51657087659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51657087659), code head `1438c95f6ed2ba375e90d43af35790d68cc96413`.

## 1. The legal stages remain distinct

| Stage | Legal object | Current model treatment |
|---|---|---|
| s 4(1) | Allegation supporting access to complainant/application route | Typed `Allegation`; target, parties, form and actor attribution linked. Not a merits finding. |
| s 4(6) | Supporting affidavit by a person with knowledge may accompany application | `Section4SupportingAffidavitFacts`; the affidavit is permissive, not a universal filing precondition. |
| s 4(7) | Application and accompanying material are captured by the clerk | Capture/record administration is modelled separately from whether the allegation is true. |
| s 5(1) | Court considers application; additional evidence may be received and, if received, forms part of the record | `Section5ConsiderationFacts`; consideration, receipt and record inclusion remain distinct. |
| s 5(2) | Court must issue an interim order if prima facie domestic-violence evidence, resulting/likely harm and immediate necessity are all satisfied | Three cumulative predicates remain separate. The prima facie evidence link is not a final merits finding. |

## 2. Provenance is not admissibility, sufficiency or truth

The existing consumer links establish structural consistency: matching parties, complainant target, incident classification, evidence form and respondent/third-party attribution. They do not establish where an item originated, who created or supplied it, whether it was altered, whether it was received into the court record, whether it is admissible, or what weight the court assigns it.

Those are distinct questions. A source/document identifier can support traceability, but equality of opaque identifiers cannot authenticate a document or prove its contents. A record's presence in the court file does not, by itself, establish admissibility or truth. Conversely, do not add a universal affidavit requirement to s 4(1) or s 5(2): s 4(6) is permissive, and s 5(1) expressly contemplates additional evidence.

## 3. Candidate provenance model — not yet enacted as code

A future implementation should use separate records rather than a single “evidence valid” Boolean:

- **Evidence item identity:** stable in-model ID for the item relied upon.
- **Origin record:** creator/supplier role, source event or document, and the asserted relationship between the item and the incident.
- **Receipt/record event:** whether and when the item was submitted/received and whether it forms part of the relevant application/court record, where the statutory procedure requires this.
- **Authentication status:** an evidence-status assertion with its own source and decision-maker; never inferred from identifier equality.
- **Admissibility determination:** a separate legal/judicial assessment, not inferred from provenance or record inclusion.
- **Prima facie assessment:** a court-attributed assessment of the evidence at the interim stage; it must not require proof on a final merits standard.
- **Final finding:** remains a separate object and standard.

The record must also preserve the distinction between evidence that supports an allegation and evidence that satisfies the s 5(2) prima facie threshold. An allegation's existence is not evidence of every constituent statutory predicate.

## 4. Implementation sequencing and regressions

1. First identify the actual prescribed application fields and the s 4(7)/s 5(1) record events in the already reconciled Act/Regulations/forms corpus.
2. Add source/document identity fields only where those process records support them; do not create a statutory requirement for a particular document type where the Act does not.
3. Bind the s 4 allegation to its submitted application record without making the affidavit route mandatory.
4. Bind the s 5 prima facie evidence to the relevant received evidence/court record, while keeping admissibility and judicial weight explicit and independently assessed.
5. Test: allegation with no affidavit; affidavit supplied by a knowledgeable person; additional evidence received and recorded; evidence item not received; source/record ID mismatch; inadmissible item not silently treated as admissible; prima facie threshold without final merits proof; harm and immediate necessity independently absent.

## 5. Disposition

U-087 remains **OPEN**. The consumer-link implementation is verified, but provenance, authentication, admissibility and judicial assessment have not been formalised. This audit narrows the implementation plan and prevents accidental promotion of audit metadata into statutory elements. Independent South African legal review remains necessary for the admissibility/assessment boundary.


## Final DVA-scope disposition — 25 December 2026

The DVA-specific lifecycle in this audit is now represented and verified. Section 4(6) preserves the permissive supporting-affidavit route; s 4(7)(a)–(b) separates repository capture from immediate submission and binds the complete captured supporting-affidavit identity set to the ordinary-route submission; s 5(1) preserves discretionary receipt, oral/affidavit forms, initial-consideration stage and same-item record inclusion; s 6(1A)/s 6(2) distinguish prior s 5(1) evidence from further hearing evidence and bind the latter to its own direction/adduction/record stage. Exact-head full CI passed at `c1b62083e1c1bb651caaece514ba234387de0f83` in [run 51675417813](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51675417813), including executable model inventory.

**Scope decision:** do not add authentication, admissibility, evidential weight, truth or final-merits predicates as if they were elements imposed by these DVA provisions. The audit has not identified a DVA source requiring those additional predicates. The model explicitly avoids inferring those matters from document identity, receipt or record inclusion. They remain external legal/factual matters and are not a reason to expand this DVA formalisation into a general law-of-evidence model. U-087 is therefore resolved for the DVA statutory lifecycle. U-082 remains open for the separate real-world document-universe, repository/directive and s 6A commencement boundaries.
