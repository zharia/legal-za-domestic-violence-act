# DVA section 13(1)(a)–(b), (2) — service identity and fee assistance

**Date:** 28 December 2026  
**Provision:** DVA s 13(1)(a)–(c) and s 13(2); s 13(1) substituted by Domestic Violence Amendment Act 14 of 2021, s 19; s 13(2) retained  
**Primary wording:** DVA 116 of 1998, s 13; Act 14 of 2021, s 19, GG 45824, printed p. 54.

## Statutory structure

- **s 13(1)(a):** every document under the Act must be served immediately on the person affected at their residence, place of business, employment or study, in the prescribed manner, by the clerk of the court, sheriff or peace officer.
- **s 13(1)(b):** where complainant and respondent share the same residence, the specified s 5/s 6 documents must be served by hand personally on the respondent or complainant according to the statutory document group.
- **s 13(1)(c):** where the court is satisfied prescribed service cannot be effected, it may order service in the form or manner specified in that order.
- **s 13(2):** regulations under s 19 must provide State financial assistance for service fees for a complainant or respondent who lacks means to pay fees for a service under the Act.

## Lean implementation

Added `DVAActOnly/Section13ServiceAndFees.lean` and integrated it into `DomesticViolenceActCore.lean`.

### Affected recipient and service actor

The ordinary-service identity wrapper binds the person actually served to the person affected by the same document. The peace-officer route consumes the DVA section 1 definition and binds the asserted status evidence to the same actor identity. The sheriff qualification remains opaque; no external sheriff or service rules are imported.

The existing section 13 service model retains the immediate-service condition, the four listed service locations, the prescribed-manner reference and the clerk/sheriff/peace-officer actor alternatives. The separate alternative-service module preserves the paragraph (c) court order, inability finding, DVA-defined court and specified alternative form/manner.

### Fee assistance

The retained subsection (2) is modelled as a scheme-level duty covering both statutory beneficiary classes: complainants without means and respondents without means. For a service under the Act where a fee is payable and the beneficiary lacks means, the model requires State financial assistance through the statutory scheme. It does not formalise the regulations, invent a means threshold, or create a direct individual payment order.

## Scope boundary

No prescribed service rules, regulations, external sheriff qualification or other enactment is imported. The DVA's external section 19 reference remains opaque.

## Verification

The module and core projection are committed on `main`. Exact-head full CI is pending; this increment is not yet accepted.


## Identity-join refinement — 28 December 2026

The actual service recipient is now identity-bound to the person affected by
the same document. The peace-officer route is composed into that service
predicate: the DVA section 1 peace-officer evidence must identify the same
actor who effected service. Positive and mismatch regressions cover the
end-to-end route. Clerk identity remains bound through the existing qualified
clerk model; the sheriff remains an opaque DVA-listed actor class.


## Sheriff and peace-officer definition closure — 29 December 2026

The s 13(1)(a) ordinary-service and s 13(1)(b) shared-residence service routes now require the DVA s 1 sheriff or peace-officer qualification when that actor route is selected. The s 13 peace-officer route does not add a court-identification requirement absent from s 13(1)(a). External Sheriffs Act and Criminal Procedure Act rules remain opaque. Positive/negative actor regressions are in `DVAActOnly/ClerkConsumersSections7To13.lean`. Exact-head CI pending. Source: `source/dva-section1-sheriff-peace-officer-service-consumers-2026-12-29.md`.


## Sheriff and peace-officer service actor qualification — accepted 29 December 2026

Section 13(1)(a)–(b) service actors now consume the DVA s 1 sheriff and peace-officer qualifications, tied to the same actor identity. Both appointed and acting sheriff alternatives are represented. The s 13 peace-officer route does not inherit the court-identification requirement found in ss 5/6. The shared-residence and residence-definition service modules carry the same qualified actor evidence. Exact-head full CI [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed at `557cef1764b59d9cc3b2e10ef9f0a769aafe0491`. External Sheriffs Act/Criminal Procedure Act tests remain opaque.


## Section 13(2) beneficiary and service-document join — 29 December 2026

The s 13(2) fee-beneficiary bridge in `DVAActOnly/Section13FeeBeneficiaryDefinitionLink.lean` now binds the fee record to the identity of the actual service document. This prevents an otherwise qualifying complainant/respondent means-assistance record from being attached to a different service document. The respondent branch continues to consume the DVA s 1 respondent/complainant definition link; the complainant branch retains the direct DVA s 1 complainant qualification already required by the base fee predicate.

A full model-inventory run exposed an invalid projection in the respondent-branch theorem. The proof was repaired with an explicit proposition shape, and the document-identity mismatch regression was added. Exact-head CI for the repaired and extended code is pending; no acceptance is claimed until that run passes.


The respondent-definition bridge has been narrowed to the statutory trigger: it requires a DVA s 1 respondent/complainant link when the fee is for service under the Act, a fee is payable and the respondent beneficiary lacks means. A non-triggered respondent fee case does not require a respondent-definition evidence package. The fee record remains bound to the actual service document. Positive, missing-link, wrong-beneficiary and non-triggered boundary cases are recorded. Exact-head full CI [52552899600](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52552899600) passed at code head `bb43a7c367c6f57d82e4eea149b21830424fa61c`, including the DVA-only boundary, proof-hole scan, full Lean build and executable model inventory. **Accepted.**
