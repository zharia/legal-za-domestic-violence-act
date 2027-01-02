# DVA section 1 harassment — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “harassment”, substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed pp. 10–12. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first definition note and exact Gazette hierarchy: `source/dva-section1-harassment-2026-12-27.md` and `source/section-1-harassment-intimidation-physical-abuse-exact-collation.md`.

## Source-first semantic check

The definition has nine top-level paragraphs and ten operative mechanisms because paragraph (a) contains two alternatives. The existing typed model preserves the paragraph-specific conditions, including:
- related-person targets only in paragraph (a), with same complainant/target identity linkage;
- paragraph (b)'s “whether or not” wording (no requirement that conversation ensue or information be conveyed);
- paragraph (c)'s repeated delivery versus leaving-for-discovery alternatives;
- the DVA's separate non-electronic “communication” and “electronic communication” classes;
- paragraph (d)'s same-item identity and event/category matching;
- paragraph (e)'s monitoring/tracking and lack of consent;
- paragraph (f)'s unauthorised entry into an exclusive area;
- paragraph (g)'s exclusive-use/possession and unreasonable-interference requirements, without importing a vested-interest alternative from damage to property; and
- the distinct disclosure effects for paragraphs (h) and (i).

The unresolved paragraph (a) relative-clause scope remains represented under both recorded readings; neither is newly declared settled.

## Act-only operative consumer

Direct symbol search for `DVASection1HarassmentQualifies` identifies the section 1 domestic-violence umbrella as the direct consumer. The umbrella binds the harassment form and same complainant identity and delegates to the typed predicate. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence.

Added a positive s 5(2) regression using paragraph (e): non-consensual monitoring/tracking of the complainant's movements, activities or associations. It carries the typed form through the umbrella and respondent link into the interim-order prima-facie evidence gateway. The predicate's consent boundary and complainant-target identity are explicit in the fixture.

## Boundary

No regulation, National Instruction, external statute or case-law proposition is imported. The paragraph (a) syntactic ambiguity remains open for legal review. No actor identity condition is invented for this form where the typed definition does not supply one.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `99f69b69e052daeaefe17af40bda1b4127d9c225`. Exact-head full CI [52413972369](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413972369) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `99f69b69e052daeaefe17af40bda1b4127d9c225`. Accepted.

## A5 literal occurrence disposition — 12/12

The current repository consolidated transcription contains **12** literal hits for “harassment”: seven in s 1 and five in appended Schedule/Laws Amended text. All are classified:

| Transcription line | Context | Disposition |
|---:|---|---|
| 146 | s 1 communication definition refers to the harassment definition | cross-reference to the harassment-only communication class |
| 226 | s 1 domestic-violence component “harassment” | operative component; section 1 umbrella is the direct consumer |
| 228 | s 1 “sexual harassment” component | separate sexual-harassment definition, not an additional harassment-predicate consumer |
| 369 | s 1 harassment definition head | definition source unit |
| 530 | s 1 sexual-harassment definition | separate defined term; not the harassment predicate |
| 598 | s 1 reference to the Protection from Harassment Act 17 of 2011 | external-Act cross-reference; external qualification remains opaque |
| 600 | s 1 “harassment in terms of that Act” | external-Act classification; no DVA predicate imported |
| 2185 | Schedule/Laws Amended | amendment text, not DVA operative use |
| 2187 (two hits) | Schedule/Laws Amended | amendment title and Act title, not DVA operative use |
| 2193 | Schedule/Laws Amended | amendment text, not DVA operative use |
| 2205 | Schedule/Laws Amended | amendment text, not DVA operative use |

The single operative DVA predicate consumer remains the section 1 domestic-violence umbrella; its generic downstream complainant/respondent, s 4 and ss 5–6 consumers are not misrepresented as independent harassment-specific predicates. The paragraph (a) relative-clause ambiguity remains an explicit legal interpretation hold, but it does not leave an occurrence unclassified: both readings remain represented in the model.

**A5 status:** per-occurrence disposition staged for exact-head documentation CI. This closes the 12/12 literal occurrence classification for the comparison transcription; it does not close the paragraph (a) legal interpretation hold.
