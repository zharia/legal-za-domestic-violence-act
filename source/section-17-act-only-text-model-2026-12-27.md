# Current Act section 17 — offence and penalty model

**Scope:** current amended Domestic Violence Act 116 of 1998, s 17 only. This replaces the former historical text-version crosswalk. Superseded offence and penalty wording is not a formalisation target.

## Current operative structure

- **s 17(1)(a):** contravention of any prohibition, condition, obligation or order imposed under s 7.
- **s 17(1)(b):** contravention of the absolute identity-publication prohibition in s 11(2)(a).
- **s 17(1)(c):** failure to comply with a court direction under s 11(2)(b).
- **s 17(1)(d):** in an affidavit referred to in s 8(4)(a), or in a declaration relating to any application contemplated in the Act, wilfully making a false statement in a material respect. The document routes are alternatives; material falsity and wilfulness are cumulative.
- **s 17(1) penalties:** paragraph (a), first conviction: fine or imprisonment up to five years or both; second/subsequent conviction: fine or imprisonment up to ten years. Paragraphs (b)–(d), first conviction: fine or imprisonment up to two years or both; second/subsequent conviction: fine or imprisonment up to four years or both.
- **s 17(2):** offence under s 5A(3); fine or imprisonment up to six months or both.
- **s 17(3):** s 5B(11)(a)–(d) failure routes; provider and employee actor classes and their distinct penalty limits are modelled.
- **s 17(4):** offence under s 2B(4); fine or imprisonment up to three months or both.

## Active current-only model

DVAActOnly/Offences.lean now contains one DVASection17Subsection1OffenceCommitted predicate, one DVASection17ParagraphDCurrentTextSatisfied predicate and one DVASection17CurrentPenaltyFor function. It no longer accepts a historical text-version argument, exposes a three-version inventory, or retains the superseded affidavit-only paragraph (d) predicate. DomesticViolenceActCore.lean exposes the same current-only predicates.

The s 17(1)(a) link binds an actual issued s 7 order, included term, breach event, respondent and current s 7 term validity. The s 17(1)(b)–(c) links bind the same s 11 publication/direction events and affected-party/court identities. The s 17(1)(d) affidavit and declaration links bind the relevant document/application/declarant. Sections 17(2)–(4) compose with the corresponding DVA-internal offence predicates.

## Commencement and legal-proof boundary

The current amended text is the sole model target. The effective interval of the Act 14 substitution remains unresolved under the permitted source boundary. Act 15 of 2023 s 19 supplies the current paragraph (d) wording; no historical paragraph selector or inferred commencement date is retained. Criminal fault beyond express statutory elements, evidential admissibility, authenticity, proof standards and independent legal review remain external assurance matters, not invented DVA offence elements.


## 1 January 2027 — s 17(1)(a) and (d) identity corrections

The current-only s 17 model now represents paragraph (a) with a typed s 7 order/term/breach record, binding the breach to the same order, term kind, term and respondent and requiring current operativeness. Paragraph (d) now represents affidavit/declaration routes with same-document and same-declarant identity; the declaration is bound to the same Act application. Material falsity and wilfulness remain cumulative. Positive/negative regressions and active-core projections are included. Exact-head CI pending.


## 1 January 2027 — typed offence-link corrections

The s 17(1)(a) offence now binds the breach to the same issued s 7 order, operative term, term kind and respondent. The s 17(1)(d) affidavit route directly consumes `DVASection8BreachAffidavitFacts`, requiring prescribed form and the s 8(4)(a) contravention statement, and binding the false statement to the same affidavit identity and complainant/declarant. The declaration route binds to the same Act application, document and declarant. Materiality and wilfulness remain cumulative. Exact-head full CI passed at `18f37e9f8b9835324a815ba667d73be8e3d69380` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53104451043)).
