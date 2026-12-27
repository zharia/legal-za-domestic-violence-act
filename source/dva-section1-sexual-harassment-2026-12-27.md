# DVA section 1 sexual harassment — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises only the DVA definition of "sexual harassment" in section 1(1), as substituted by Act 14 of 2021, section 2, GG 45824, printed page 16. The exact enacted wording and current-transcription comparison are recorded in `source/section-1-new-definitions-minister-through-sexual-harassment-exact-collation.md`; the nested source hierarchy and semantic mapping are in `source/b1-primary-source-reconciliation-section-1-sexual-harassment-2026-12-25.md`.

No other statute, regulation, policy, case-law test or external instrument is imported.

## Statutory routes

The definition has four independent routes:

1. Unwelcome sexual attention from a respondent who knows or ought reasonably to know that the attention is unwelcome.
2. Unwelcome explicit or implicit behaviour, suggestions, gestures, remarks, communications sent or delivered, or electronic communications disclosed to the complainant, of a sexual nature OR regarding the complainant's or a related person's sexual orientation, gender or gender expression, by a respondent, with the effect of offending, intimidating or humiliating the complainant.
3. An implied or expressed promise of reward made to the complainant if they comply with a sexually oriented request.
4. An implied or expressed threat of reprisal made to, or actual reprisal against, the complainant for refusal to comply with a sexually oriented request.

## Formalisation

Added `DVAActOnly/SexualHarassment.lean`. The module defines four mechanisms, six paragraph (b) conduct kinds, explicit/implicit expression modes, and the three content-nature alternatives. The related-person content route requires a DVA-defined related person linked to the same complainant; the complainant-attribute and sexual-nature alternatives do not require a related-person record.

Every route binds the actor to the respondent and the target to the complainant. Paragraph (a) requires unwelcome sexual attention and actual/constructive knowledge. Paragraph (b) requires unwelcome conduct, a listed conduct kind, explicit/implicit mode, one statutory content-nature route, and the statutory offending/intimidating/humiliating effect. Paragraph (c) preserves implied and expressed reward modes and the sexually oriented request. Paragraph (d) preserves implied and expressed threat modes separately from actual reprisal, together with the request and refusal.

The reward/threat modes are represented explicitly so that the word "implied" is not collapsed into a generic promise/threat Boolean. No external consent, workplace, employment, criminal or other test is introduced.

## Regressions

Positive/negative fixtures cover:
- paragraph (a) knowledge and actor/target mismatch;
- paragraph (b) conduct effect, content nature, and related-person identity;
- paragraph (c) reward conditional on a sexually oriented request, including rejection where the mode is absent;
- paragraph (d) threat and actual-reprisal alternatives, with refusal/request linkage and rejection where threat mode is absent.

## Verification

The initial standalone module passed exact-head workflow 52168963346 at commit `dc340a38127356b9fde496c146cec29b267e84ce`. Core integration initially failed because the paragraph (b) effect theorem projected one conjunction level too shallow after the content-nature condition. The projection is corrected; the implied/expressed mode refinement and correction are in commits `99ba1ef329f22130fd752498689f76ee5e0351cb`, `ab3b91d7819ece13dda8445dd21bf3964609ce15`, and `8e05fb35c5588b909a3dc8215dc7e667a04707db`. Exact-head full CI for the latest integrated head remains pending.
