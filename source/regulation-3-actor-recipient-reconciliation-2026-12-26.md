# Regulation 3 — explanation of notice: actor and recipient reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 3, printed pp. 269–270 (PDF pp. 4–5).  
**Related Act provision:** DVA s 2(c).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Source-unit reconciliation

| Unit | Enacted requirement | Model disposition |
|---|---|---|
| 3(1), opening | A member of SAPS bears the duty, if reasonably possible | `actorIdentity`, `actorIsSapsMember`; all duties remain under the reasonable-possibility implication |
| 3(1)(a), opening | Explanation is given to the complainant or a person acting on the complainant's behalf | Typed `Regulation3ExplanationRecipient` with distinct complainant/representative routes; recipient identity is joined to the complainant identity |
| 3(1)(a)(i) | SAPS assistance as circumstances require, including assisting or arranging suitable shelter and medical treatment | Separate `explainsSapsAssistanceAsCircumstancesRequire` and `explainsSuitableShelterAndMedicalTreatmentArrangements` predicates |
| 3(1)(a)(ii) | Right to apply for a protection order even without a criminal complaint, and right to apply simultaneously for a safety-monitoring notice to ensure safety, health and wellbeing | Separate protection-order and `explainsSimultaneousSafetyMonitoringNoticeForSafetyHealthWellbeing` predicates |
| 3(1)(a)(iii)–(iv) | Criminal-complaint right and purpose of notice | Separate predicates |
| 3(1)(b)–(d) | Hand notice to complainant, read it, and direct complainant to website | Separate complainant-directed predicates |
| 3(1)(e) | Ask whether contents are understood and whether further information is required | Separate inquiry predicates |
| 3(1)(f) | On request, explain any ununderstood part and remedies/criminal-complaint right | Request-conditioned conjunction |
| 3(1)(g)–(h) | Identify clerk as further information source and explain online application/portal access | Separate predicates |

## Refinement made

The previous model represented the explanation content and delivery steps but omitted the expressly designated actor and did not distinguish the recipient of the substantive explanation from the complainant, to whom the later notice-delivery and inquiry steps are directed.

The refined `Regulation3Explanation` now records the responsible actor identity and SAPS qualification, complainant identity, explanation-recipient role and identity. If the explanation is given to the complainant, the identities must match. If given to a person acting on the complainant's behalf, the representative identity must be distinct. The notice handover, reading, website direction and inquiries remain separately directed to the complainant. The complete list remains conditional on reasonable possibility; the model does not convert that qualifier into an absolute duty.

## Regression coverage

- Positive complainant-recipient path.
- Positive person-acting-on-behalf path with a distinct identity.
- Negative non-SAPS actor.
- Negative representative path that reuses the complainant identity.
- Negative missing complainant identity.
- Negative omission of shelter/medical arrangements or the simultaneous safety-monitoring explanation when performance is reasonably possible.
- Negative omission of the criminal-complaint explanation when performance is reasonably possible.
- Positive boundary showing the reasonable-possibility qualifier is not erased.

## Boundaries

This is a formalisation of the regulatory actor, recipient and process requirements. It does not prove that an actual SAPS member performed the explanation, that a recipient understood it, or that shelter/medical services were available. It does not determine whether a particular situation made performance reasonably possible. Those are evidence/fact and legal-application questions.

The source-to-model reconciliation of Regulations 1–37 remains open. This increment does not close the separate Form 1 field-schema audit or the Act-level source-authority and legal-review gates.
