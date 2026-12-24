# Section 4–6 evidence lifecycle source-boundary audit

**Review date:** 24 December 2026  
**Issue:** U-087  
**Sources inspected:** DVA ss 4(6)–(7), 5(1)–(3), 6(1A)–(2); Act 14 of 2021 s 7 and s 9; Domestic Violence Regulations, 2022 (GN R.3289), as amended; prescribed-form inventories and exact Gazette collations.

## 1. Section 4(6): supporting affidavits are permissive

The enacted subsection states that supporting affidavits by persons who have knowledge of the matter concerned may accompany the application. This is permissive. It does not make an affidavit a universal precondition to a valid application, nor does the subsection itself establish that an affidavit is true, admissible or sufficient.

The model and any future provenance layer must therefore allow:
- an application with no supporting affidavit;
- one or more supporting affidavits from persons with knowledge;
- a supporting affidavit as an attachment to, but not the same object as, the application.

## 2. Section 4(7): repository capture and immediate submission are distinct

The current s 4(7)(a) requires the clerk to capture applications referred to in s 4(1)(b), any supporting affidavit and prescribed information in the integrated electronic repository.

Section 4(7)(b) is a separate sibling duty. It requires the clerk immediately to submit to the court an application referred to in s 4(1)(b)(i) and supporting affidavits. Its application scope is narrower than the s 4(7)(a) capture scope.

The model must not infer:
- that capture proves the repository is operational or that the document was actually captured;
- that capture and immediate submission are the same event;
- that s 4(7)(b) applies to every s 4(1)(b) filing route;
- that the s 6A repository-establishment commencement question is resolved by s 4(7)(a)'s commencement.

The existing document-specific capture work under U-082 is a model correlation and statutory duty representation, not proof of actual production repository operation.

## 3. Section 5(1): court receipt/consideration and record inclusion

The enacted s 5(1) concerns the court's consideration of the s 4(1)(b) application as soon as reasonably possible. It permits the court to consider additional evidence, including oral evidence or affidavit, and requires evidence received for that purpose to form part of the record.

This creates separate concepts:
1. application lodged/submitted;
2. application considered by the court;
3. additional evidence received/considered;
4. evidence included in the court record.

An affidavit is one possible form of additional evidence, not the exclusive form. The court's discretion to receive additional evidence must not be converted into a requirement that additional evidence always be received. The record condition attaches when such evidence is received.

The existing Section5AdditionalEvidenceRecordLink correlates a received item with its record item. It does not establish source authenticity, admissibility, truth, weight or a judicial finding.

## 4. Section 5(3) and section 6: later hearing evidence is a distinct stage

Section 5(3)(a) distinguishes the record of evidence taken by the court from the application, supporting affidavits and original interim order in the service packet.

Sections 6(1A)(a)–(b) and 6(2)(a)–(b) distinguish:
- evidence previously received under s 5(1); and
- further affidavits or oral evidence which the court may direct at the hearing and which must form part of the proceedings record.

The s 6 hearing-stage evidence should not be collapsed into the s 5(1) initial-consideration stage. The source wording also does not warrant treating every s 6 evidence item as an application attachment or a repository capture item under s 4(7)(a).

## 5. Prescribed forms: do not infer an unsupported evidence mapping

The repository's form inventory identifies Form 6 as the application and Form 6A as a separate office-use-only personal-information attachment, not to be served on the respondent. Form 3 is an adult reporter affidavit recording knowledge, belief or suspicion of domestic-violence acts. The source material inspected does not establish that Form 3 is the universal or exclusive “supporting affidavit” contemplated by s 4(6), or that every s 5(1) affidavit must use a single prescribed form.

Accordingly, the formal model should not identify Form 3 as the mandatory s 4(6) affidavit or equate it with every affidavit/oral-evidence item received under ss 5(1) or 6(1A)/6(2). Any such mapping requires an express regulation or form instruction source anchor.

## 6. Evidence lifecycle model boundaries

| Stage | Source anchor | Formal meaning | What it does not prove |
|---|---|---|---|
| Application | s 4(1), prescribed Form 6 | Filed application object | Truth of allegations |
| Supporting affidavit | s 4(6), permissive | Optional application accompaniment | Mandatory filing condition or admissibility |
| Repository capture | s 4(7)(a) | Clerk capture duty for specified classes | Actual repository availability/operation |
| Immediate submission | s 4(7)(b) | Clerk-to-court dispatch for s 4(1)(b)(i) route | Same event as capture |
| Additional evidence | s 5(1) | Court-directed/received evidence; oral or affidavit | Final proof or admissibility |
| Record inclusion | s 5(1), s 6(1A)(b), s 6(2)(b) | Inclusion of evidence actually received/adduced at the relevant stage | Authentication or judicial weight |
| Hearing-stage further evidence | s 6(1A)(b), s 6(2)(b) | Further oral/affidavit evidence directed by court | Same lifecycle stage as s 5(1) |

## 7. Next formalisation requirements

Before adding further provenance code:
1. represent the evidence lifecycle stage explicitly (application accompaniment, s 5(1) additional evidence, s 6 hearing-stage evidence);
2. preserve the permitted evidence forms at each stage, including oral evidence where the Act says so;
3. link a record entry to the same evidence item and stage;
4. make any source-origin or document-form mapping only where an enacted or prescribed instrument expressly supports it;
5. keep authentication, admissibility, judicial weight, prima facie assessment and final findings as distinct concepts;
6. add positive/negative tests for wrong-stage substitution, wrong-item record inclusion, optional affidavit absence, oral-evidence acceptance and the court's discretion not to receive additional evidence.

**Disposition:** this audit advances U-087 source anchoring but does not close it. No new provenance code is added in this tranche. Source hierarchy and commencement gates A1/A3 remain open, and the s 6A repository commencement/operability boundary is expressly reserved.


## Implementation update — staged evidence lifecycle (24 December 2026)

The source-boundary requirements above now have a first Lean implementation tranche:

- `DvaEvidenceForm` distinguishes affidavit from oral evidence without asserting a universal prescribed form.
- `DvaEvidenceLifecycleStage` distinguishes application accompaniment, s 5(1) initial consideration and s 6 hearing.
- `Section5AdditionalEvidenceLifecycleLink` preserves discretionary receipt. If additional evidence is received, a form must be specified and the received item must be the same item recorded at the s 5(1) stage.
- `Section6FurtherEvidenceLifecycleLink` applies only where the court directs further hearing evidence. If it is adduced, the same item must form part of the proceedings record at the s 6 hearing stage.

Regression examples cover oral evidence at s 5(1), oral and affidavit evidence at s 6, wrong-stage substitution, wrong-item record inclusion, no s 5 receipt and no s 6 direction. These are process-stage and item-correlation contracts only. They do not assert authenticity, admissibility, truth, judicial weight, evidential sufficiency or final findings. U-087 remains OPEN pending exact-head CI, wider source/consumer reconciliation and separate modelling of any further source-supported provenance.


## Further implementation update — section 6 evidence discretion and record linkage (24 December 2026)

The first staged evidence model has now been integrated with the actual s 6 hearing routes. The initial s 6 predicates incorrectly required further affidavit/oral evidence in every no-interim or opposed hearing. The Act makes the direction for further evidence discretionary. The model now requires prior s 5(1) evidence to be considered, but requires further-evidence consideration only if the court directs it.

`Section6NoAppearanceEvidenceLifecycleLinkedCompliant` and `Section6OpposedHearingEvidenceLifecycleLinkedCompliant` bind the direction flag in each route to the same direction in `Section6FurtherEvidenceLifecycleLink`. If further evidence is adduced, it must be recorded as the same item at the s 6 hearing stage. Regression cases demonstrate that absence of a direction does not force further evidence, while directed evidence cannot be omitted from consideration or silently substituted from another stage.

This corrects the earlier overconstraint and refines U-087. Exact-head CI remains outstanding for `e94c00ee7070e4de2ef114362187cc156ef17fa4`. No claim of CI acceptance is made.

## Section 6 direction/adduction refinement

The source-to-model review exposed an asymmetry in the first lifecycle predicate: it required an evidence-form value whenever the court directed further evidence, even if no evidence was ultimately adduced; conversely, it did not prohibit an item from being marked as s 6 further evidence when no court direction existed. The revised contract makes the trigger precise:

- a court direction does not itself establish that further evidence was adduced;
- where the court directs further evidence but none is adduced, no evidence-form or record-entry obligation is activated;
- if further evidence is adduced under this s 6 route, the direction must exist, the form must be oral or affidavit (the only constructors in DvaEvidenceForm), and the same item must enter the proceedings record at the s 6 hearing stage;
- the route-level s 6(1A)/s 6(2) wrappers continue to require their direction flags to match and, where evidence is adduced, require consideration.

This is a lifecycle correction, not a claim that evidence outside a direction can never be received under another procedural power. It concerns only the modelled s 6 further-evidence route. Authentication, admissibility, truth, weight and merits remain outside this identity/stage contract.

### Verification of the direction/adduction refinement

The section 6 predicate and its new direction-without-adduction / adduction-without-direction regressions passed exact-head workflow [51671994135](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51671994135) at code head 48eae680d2473ba42a9faa2234bc2b46b71a8def. All stages passed, including the executable model inventory. This run verifies the s 6 refinement before the subsequent, separate U-082 duplicate-identity change; it is not verification of the later combined head.

## Current tranche — section 5 evidence contract (24 December 2026)

A second evidence-lifecycle task now exposes the full s 5(1) obligation as a named theorem: when a submitted s 4 application is considered and additional evidence is actually received, the item must have an oral/affidavit form, form part of the record, and be the same item recorded at the initial-consideration stage. The theorem takes the s 4 application submission and actual evidence receipt as explicit hypotheses; it does not make receipt mandatory. A negative regression rejects received evidence with no form. Existing no-receipt regression remains. Code commits: `4b310b09ca2e6617961f5504db42d1bea334df31` and `d13fa8c8fa5796652ce042cbad96d31451620e96`. Exact-head CI is pending.
