# Current Act section 11 — attendance and publication

**Scope:** current amended Domestic Violence Act 116 of 1998, s 11 only. Superseded wording is not a formalisation target.

## Current operative rules

- **s 11(1)(a):** attendance is restricted to the listed statutory classes. Support persons are limited separately to three for the complainant and three for the respondent. The court may permit another person. It may exclude any person from any part of the proceedings if satisfied exclusion is in the interests of justice.
- **s 11(1)(b):** the subsection does not limit other court powers to hear proceedings in camera or exclude persons; external powers remain opaque.
- **s 11(2)(a):** no person may publish information that might directly or indirectly reveal the identity of any party.
- **s 11(2)(b):** the court, if satisfied that it is in the interests of justice, may direct that any information relating to proceedings under the Act may not be published. The bona fide law-report exception applies where the report does not mention names or reveal the identities of parties or witnesses.

## Active model

DVAActOnly/Section11AttendancePublication.lean models only the current rule. DVASection11CourtPublicationDirectionFacts has no text-version selector. The direction predicate requires a DVA-qualified court, interests-of-justice satisfaction and information relating to DVA proceedings. It does not impose the superseded “further to” identity-prohibition restriction. The separate identity-publication prohibition remains distinct from the discretionary direction route.

The active s 17(1)(b)–(c) offence links consume these current s 11 predicates and bind publication/direction event, affected-party and court identities. The s 17 linkage is recorded in source/section-17-1-b-c-section-11-publication-direction-links-2026-12-25.md.

## Verification boundary

The source transcription and amendment operation provide provenance for the current text. The effective interval of the s 11(2) substitution remains unresolved under the permitted source boundary; no date-gated or historical alternative is retained in the active model. Exact-head full CI [52984023589](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52984023589) passed at code head `2ddeb315bde266b31ca425f0529bea7344898091`, including the DVA-only import boundary, whitespace validation, proof-hole/admitted-proof scan, Lake resolution, full Lean build and executable model inventory.
