# B1 primary-source reconciliation — section 13

**Review date:** 24 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**Provision:** Domestic Violence Act 116 of 1998, section 13, *Service of documents*  
**Original source:** GG 19537, 2 December 1998, printed p. 18 (s 13)  
**Amendment:** Domestic Violence Amendment Act 14 of 2021, s 19, GG 45824, printed p. 54  
**Commencement:** not established by permitted Act text; Act 14/2021 s 28(1) requires a proclamation, which is excluded by the binding source mandate.  
**Existing collation:** `section-13-exact-gazette-collation.md`; retained s 13(2) in `sections-10-to-14-retained-text-collation.md`  
**Status:** B1 hierarchy and version-operation reconciliation complete for current s 13(1)–(2) units and the nested shared-residence service branches. B2 semantic closure and independent legal review are not claimed.

## 1. Governing source and version boundary

Act 14/2021 s 19 substitutes s 13(1) in full, with effective date not established by permitted Act text. It does not substitute s 13(2), which remains original text. The exact s 13(1) collation records the amendment markup and the current working-text comparison. The retained-text collation records s 13(2) against the original Act, GG 19537, printed p. 18.

Accordingly:
- original s 13(1): 15 December 1999 through 13 April 2023;
- substituted s 13(1): effective interval not established by permitted text; and
- s 13(2): retained original text within the bounded five-Act amendment corpus; its effective commencement date is not established by permitted text.

The existing page-image register records Act 14/2021 printed p. 54 as inspected. This note reuses that record; it does not claim a fresh screenshot or blanket line-by-line comparison.

## 2. Statutory hierarchy and legal-effect classification

| B1 unit / source locator | Statutory parent | Legal-effect class | Disposition |
|---|---|---|---|
| Section component, current-text line 1822 | s 13 | Component heading / navigation only | Not a separate operative rule. |
| s 13(1), line 1825 | s 13 | Parent/container | Contains paragraphs (a), (b) and (c); the blank marker itself adds no separate rule. |
| s 13(1)(a), line 1826 | s 13(1) | Mandatory duty / prescribed service rule | Every document under the Act must be served immediately on the person affected, at their residence or place of business, employment or study, in the prescribed manner, by the clerk, sheriff or peace officer. |
| s 13(1)(b), line 1830 | s 13(1) | Conditional mandatory duty | Triggered where complainant and respondent share the same residence; the document categories and recipients are then specified in nested subparagraphs (i) and (ii). |
| s 13(1)(b)(i), line 1832 | s 13(1)(b) | Mandatory personal hand-service branch | The documents in ss 5(3)(a) or (4) and 6(5)(a) must be served by hand on the respondent personally. |
| s 13(1)(b)(ii), line 1835 | s 13(1)(b) | Mandatory personal hand-service branch | The documents in ss 5(7)(c) and 6(5)(b) must be served by hand on the complainant personally. |
| s 13(1)(c), line 1838 | s 13(1) | Conditional judicial discretion/power | If the court is satisfied that prescribed service cannot be effected, it may order service in a specified alternative form or manner. |
| s 13(2), line 1843 | s 13 | Mandatory regulation-making direction | Regulations under s 19 must provide State financial assistance for service fees to a complainant or respondent who lacks the means to pay fees for any service under the Act. This is a duty about the regulatory scheme, not a self-executing adjudicated payment entitlement. |

The nested personal-service branches are children of s 13(1)(b), not siblings of paragraphs (a)–(c). The subsection (1) marker is a parent/container; it does not introduce an additional unnumbered operative rule.

## 3. Amendment operation and construction boundary

Act 14/2021 s 19 substitutes the whole of s 13(1). The exact collation records:
- “forthwith” is omitted and “immediately” inserted;
- the general alternative “or as the court may direct” is omitted from paragraph (a)'s ordinary service-agent list;
- the ordinary service agents remain the clerk of the court, sheriff or peace officer, acting in the prescribed manner;
- paragraph (b) sets out two distinct personal hand-service branches where the parties share the same residence; and
- paragraph (c) preserves a separate court-authorised alternative-service power only where the court is satisfied prescribed service cannot be effected and specifies the alternative form or manner.

Paragraph (c) is not a revival of the deleted general “or as the court may direct” alternative in paragraph (a). It is a conditional judicial power with its own statutory trigger.

Subsection (2) is outside the 2021 substitution. Its duty is to require regulations to provide financial assistance for service fees to both statutory beneficiary classes (complainant and respondent) where the person lacks means. It should not be misclassified as an individual payment order or as part of the paragraph (a)–(c) service sequence.

## 4. Existing Lean correspondence — not B2 closure

Existing model anchors include:
- ordinary service: `Section13ServiceFacts`, `Section13ServiceCompliant`, `Section13ServiceRecipientIdentityLink`, `Section13ServiceRecipientIdentityLinkedCompliant`;
- shared-residence service: `Section13SharedResidenceServiceCompliant`, `Section13SharedResidenceDefinitionLink`, `Section13SharedResidenceDefinitionLinkedCompliant`;
- alternative service: `Section13AlternativeServiceAssessment`, `Section13AlternativeServiceJudicialLink`, `Section13AlternativeServiceJudiciallyLinkedPermitted`;
- actor qualifications: clerk, sheriff and peace-officer links in `WholeAct.lean`;
- s 13(2) scheme duty and individual trigger: `Section13FinancialAssistanceProvisionRequired`, `Section13ServiceFeeAssistanceFacts` and associated predicates.

These are candidate semantic consumers. Their presence does not prove full coverage of every document type, service proof, prescribed manner, timing boundary, recipient identity, actor qualification, shared-residence condition or alternative-service exception. The separate s 13(2) scheme-level duty must not be conflated with an individual service-fee assistance outcome.

## 5. Acceptance and remaining boundary

- [x] Confirm Act 14/2021 s 19 substitutes s 13(1) only.
- [x] Confirm s 13(2) remains original text and distinguish its effective interval.
- [x] Reconcile the parent/child hierarchy and nested s 13(1)(b)(i)–(ii) service branches.
- [x] Preserve the distinction between ordinary service, shared-residence hand service and court-authorised alternative service.
- [x] Classify s 13(2) as a mandatory regulation-making duty with two beneficiary classes.
- [x] Link the source units to existing Lean candidates without claiming B2 closure.
- [ ] Complete B2 AR-069–070 semantic assessment and adversarial regression review.
- [ ] Complete remaining A1 source-currency/discrepancy work and the full B1 nested-unit register.
- [ ] Obtain independent South African legal review.

**No Lean code changed in this source tranche.** It is an A1/B1 source-structure and version-operation increment only.

## 6. Primary authorities

- Original Act 116 of 1998, GG 19537, 2 December 1998, printed p. 18: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Act 14 of 2021, GG 45824, s 19, printed p. 54: https://www.justice.gov.za/legislation/acts/2021-014.pdf

- Existing source/version records: `section-13-exact-gazette-collation.md`; `sections-10-to-14-retained-text-collation.md`.


## 7. Latest B2 implementation correspondence — bounded section 13 semantic increments (29 December 2026)

The active module map above is now current for the latest s 13 implementation:

- s 13(1): `DVASection13SharedResidenceEndToEndCompliant` composes immediate service and the shared-residence personal hand-service rule over the same actor, document, affected recipient and DVA-defined residence; `DVASection13AlternativeServiceExecutionCompliant` binds actual execution to the court order, document, affected person, recipient and specified alternative form/manner, and rejects alternative execution without an order.
- s 13(2): `DVASection13FeeBeneficiaryDefinitionLinkedCompliant` binds fee assistance to the actual service document and beneficiary identity, with the respondent-definition link required only when the statutory respondent trigger is met.

Exact-head full CI [52552899600](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52552899600) accepted the refined Section 13 increment; later full inventory [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989) compiled and executed these modules again. These are bounded semantic increments, not closure of AR-069/070. The source-unit/version audit, full row-level B2 review, complete per-unit test coverage, reverse traceability and independent legal review remain open.
