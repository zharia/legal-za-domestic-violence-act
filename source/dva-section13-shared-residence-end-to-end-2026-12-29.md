# Stage 1 — DVA section 13 shared-residence end-to-end service composition

**Date:** 29 December 2026  
**Source:** Act 14/2021 s 19, GG 45824, printed p. 54, substituting DVA s 13(1)(a)–(c); retained s 13(2).  
**Status:** accepted at exact code head `d12b5e10e84af568aa8fbc2e8672821209575098`; exact-head full CI [52549656289](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52549656289) passed all gates: DVA-only import boundary, pinned Lean toolchain, whitespace, proof-hole scan, Lake resolution, full formalisation build and executable model inventory.

## Source-unit proposition

Section 13(1)(a) states the general service duty: any document under the Act must be served immediately on the person affected, at one of the listed locations, in the prescribed manner, by a clerk, sheriff or peace officer. Section 13(1)(b) adds a special rule for the specified s 5/s 6 document groups when complainant and respondent share a residence: the first group must be served by hand personally on the respondent; the second group by hand personally on the complainant.

The shared-residence special rule is not a substitute for the general service duty. The two paragraphs are cumulative for the documents and factual situation covered by paragraph (b).

## Identified model gap and correction

The existing `DVASection13SharedResidencePersonalServiceCompliant` predicate checked the paragraph (b) hand/personal-service and correct-party requirements, while `DVASection13AffectedRecipientCompliant` checked paragraph (a)'s immediate service, prescribed manner, listed actor qualification and actual served-person identity. They were separate predicates and did not themselves prove that both requirements applied to the same service event, actor and affected person.

The new `DVAActOnly/Section13SharedResidenceEndToEnd.lean` composes both duties in `DVASection13SharedResidenceEndToEndCompliant`, and composes the existing `DVASection13SharedResidenceDefinitionLinked` proof so the shared place itself is a DVA-defined residence linked to the same parties. It binds:
- the same service actor identity and actor route across paragraphs (a) and (b);
- the ordinary service's person-affected identity to the paragraph (b) selected recipient;
- the actual served identity to the person affected by the document;
- the document-group-specific respondent or complainant recipient;
- the DVA-defined shared residence and the same complainant/respondent relationship;
- the ordinary service location identity to that same DVA-defined residence; and
- the same document identity across ordinary and shared-residence service; and
- immediate service, prescribed manner, hand service and personal service.

The module is imported by `DomesticViolenceActCore.lean`.

## Regression evidence

- Positive: first document group, personally served on the respondent.
- Positive: second document group, personally served on the complainant.
- Negative: actual served-person identity differs from the person affected.
- Negative: paragraph (a) and (b) service actors differ.

These tests ensure the special shared-residence route cannot pass while the ordinary immediate-service/affected-recipient requirements fail.

## Scope limits

The prescribed service manner remains an opaque DVA cross-reference. No regulation, external procedural rule or external actor qualification is imported. The service event's location is required to be the residence under paragraph (a); the ordinary-service residence identity is explicitly bound to the same place qualified under the DVA section 1 residence definition and linked to the same parties. The document identity is also bound across the two predicates. Paragraph (b)'s additional hand/personal-service requirement is joined to the same affected recipient and actor.

## Acceptance

This increment is not accepted until exact-head full CI passes, including DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
