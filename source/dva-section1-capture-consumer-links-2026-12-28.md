# DVA section 1 “capture” — repository identity and ss 4, 4A, 5, 6 consumers — 28 December 2026

## Statutory sources

- **s 1(1), “capture”**, inserted by Domestic Violence Amendment Act 14 of 2021, s 2: storing documents in the manner and format provided for in directives contemplated in s 6A(3)(i), in the integrated electronic repository. The manner and format limbs are cumulative.
- **s 4(7)(a)**, substituted by Act 14 of 2021, s 7: the clerk captures all applications referred to in s 4(1)(b), supporting affidavits and other information as may be prescribed in the integrated electronic repository.
- **s 4A(9)(b)**, inserted by Act 14 of 2021, s 8: the clerk captures the s 4A(2) application, s 4A(6) notice, returns of service on the respondent and station commander under s 4A(8), and other information as may be prescribed, on the integrated electronic repository.
- **s 5(3)(c)(ii), (4)(c), (5)(b), (7)(a), (8)(a)**, substituted by Act 14 of 2021, s 9: capture the interim order, the specified returns of service, and the written notice of an anticipated return date.
- **s 6(6)(b)**, amended/substituted by Act 14 of 2021, s 11: capture the final protection order, warrant of arrest, and the specified returns of service.

## Definition-level correction

The earlier `DVASection1CaptureFacts` required a qualified DVA integrated electronic repository and a stored document, but did not explicitly bind the repository in which the document was stored to the repository whose qualification was proved.

Added `storedRepositoryIdentity` and made equality with `repositoryFacts.repositoryIdentity` a constituent condition of `DVASection1CaptureQualifies`. A theorem projects this identity equality. The regression suite now rejects a document stored in a different repository.

The directive-specified manner and format remain opaque inputs because the DVA itself refers to s 6A(3)(i). No directive content, commencement proclamation, prescribed schema or operational evidence is imported.

## Operative consumer composition

Added `DVAActOnly/CaptureConsumers.lean`, imported into `DomesticViolenceActCore.lean`. It enumerates 17 named DVA capture-consumer kinds:

- s 4: application, supporting affidavit, other prescribed information;
- s 4A: monitoring application, monitoring notice, return of service on respondent, return of service on station commander, other prescribed information;
- s 5: interim protection order, no-interim-order return of service, anticipated-return-date written notice, interim-order return of service on respondent, return of service on complainant;
- s 6: final protection order, warrant of arrest, return of final order on respondent, return of order and warrant on complainant.

The two “other information as may be prescribed” kinds preserve the DVA's own open cross-reference only; no prescribed information or schema is modelled.

`DVASection1CaptureConsumerLinked` requires:
1. the capturing clerk identity to equal the identity in the clerk facts;
2. the actor to satisfy the DVA section 1 “clerk of the court” definition (the appointment qualification under the named external Act remains opaque);
3. the capture record's document identity to equal the consumer document identity; and
4. the record to satisfy the complete section 1 capture definition, including same-repository identity, document storage, and both manner/format limbs.

This is the definition-to-consumer identity bridge. It does not independently re-model every underlying application, order, service or return-of-service trigger; those remain the substantive conditions of the respective DVA subsections.

## Regressions and verification

Positive consumer examples cover s 4 application, s 4A notice, s 5 interim order and s 6 final order. Negative examples reject document identity mismatch, clerk identity mismatch, unqualified clerk and repository identity mismatch. The section 1 definition also has a negative same-repository regression.

Code commits: `e451795cdcb1c8eed775c122ea96626a14753856`, `dd7f4b8b4777cbf02fff54d662395ff6e2083e76`, `2fd35977cba0a7b1b772175ce488a5a0df0e96be`, `dd0cd78797f99f53fc9880bb06e13f5c2f0f8176`, `fb954b611f0f58b3877370dd601999e52d2cad62`.

Exact-head full CI [52216171269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52216171269) passed at code head `fb954b611f0f58b3877370dd601999e52d2cad62`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## A5 result

The “capture” definition now has a typed Act-only consumer bridge for all named capture document classes in ss 4, 4A, 5 and 6 in the current consolidated source. A5 remains partial for the other 51 section 1 terms, amendment-version/source reconciliation and independent review.
