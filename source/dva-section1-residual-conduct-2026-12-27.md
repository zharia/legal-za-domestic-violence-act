# DVA domestic-violence definition, paragraph (j) — residual conduct — 27 December 2026

## Scope and source

This increment formalises only paragraph (j) of the DVA definition of "domestic violence" in section 1(1), as substituted by Act 14 of 2021, section 2. Exact enacted wording and the current transcription are collated in `source/section-1-domestic-relationship-domestic-violence-exact-collation.md`, Act 14/2021 s 2, GG 45824, printed pp. 6–8.

## Statutory structure

Paragraph (j) is the residual alternative: any other behaviour of an intimidating, threatening, abusive, degrading, offensive or humiliating nature towards a complainant, where that conduct:
- harms the complainant; OR
- inspires the reasonable belief that harm may be caused to the complainant.

The "any other behaviour" boundary is preserved as an explicit predicate relative to paragraphs (a)–(i). The six nature descriptors are alternatives. The harm and reasonable-belief consequences are also alternatives.

**Critical scope boundary:** the trailing "where such conduct..." clause is textually attached to paragraph (j). It is not a section-wide proviso and is not imposed on paragraphs (a)–(i). This matches the B1 source reconciliation and the current DVA-only module composition.

## Formalisation

Added `DVAActOnly/ResidualConduct.lean`. It requires DVA respondent attribution, behaviour towards the complainant, residual status (other than paragraphs (a)–(i), retained as a DVA-internal proposition), one of the six statutory behaviour natures, and either actual harm or inspiration of a reasonable belief that harm may be caused.

Direct respondent action and third-party actor use are represented by the reusable DVA respondent-attribution type. The detailed third-party-actor qualification remains opaque pending its dedicated DVA definition module.

## Regressions

Positive tests cover all six behaviour natures, actual harm, reasonable-belief harm, and third-party actor attribution. Negative tests reject absence of both harm alternatives, behaviour already captured by paragraphs (a)–(i), and behaviour not directed towards the complainant.

## Verification

The module is integrated into `DomesticViolenceActCore`; the executable reports six behaviour natures. Exact-head full CI is pending.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports six behaviour natures. Exact-head full CI [52173764365](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52173764365) passed at code head `007a2a05028af50319d7bce516967f4f45c011c2`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
