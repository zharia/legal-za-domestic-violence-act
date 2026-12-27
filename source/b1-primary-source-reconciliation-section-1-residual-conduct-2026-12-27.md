# B1 primary-source reconciliation — DVA domestic-violence definition, paragraph (j)

**DVA anchor:** s 1(1), definition of "domestic violence", paragraph (j)  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 6–8  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023  
**Status:** source hierarchy and paragraph attachment reconciled; Act-only model accepted in exact-head full CI 52173764365.

## Source hierarchy

The domestic-violence definition contains the enumerated forms in paragraphs (a)–(i), followed by a separate residual paragraph (j). The concluding "where such conduct harms, or inspires the reasonable belief that harm may be caused to the complainant" clause is attached to paragraph (j), not to the definition as a whole.

## Paragraph (j) semantics

The residual conduct must be:
- other behaviour than the enumerated forms (a)–(i);
- of an intimidating, threatening, abusive, degrading, offensive OR humiliating nature;
- towards the complainant; and
- conduct that harms the complainant OR inspires the reasonable belief that harm may be caused to the complainant.

The two nature/effect sets are disjunctive. The harm/reasonable-belief condition is not a cumulative requirement and is not imported into paragraphs (a)–(i).

## Formalisation and tests

See `DVAActOnly/ResidualConduct.lean` and `source/dva-section1-residual-conduct-2026-12-27.md`. Regressions cover all six natures, both harm alternatives, residual status and complainant-directed conduct.

## Actor attribution

The reusable DVA respondent-attribution type permits direct respondent action or a third-party actor used by the respondent. The detailed third-party-actor definition remains a DVA-internal outstanding item; no external content is imported.
