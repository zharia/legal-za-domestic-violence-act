# A5 Act-only consumer audit — emotional/verbal/psychological abuse operative link

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “emotional, verbal and psychological abuse” in original Act 116/1998 and “emotional, verbal or psychological abuse” substituted by Act 14 of 2021 s 2, GG 45824, printed pp. 8–10. The substituted text's effective interval is unresolved under the binding permitted-source boundary. Exact wording and amendment operation are collated in `source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md`.

## Source-first semantic check

The principal definition requires one of six conduct descriptors—degrading, manipulating, threatening, offensive, intimidating or humiliating—towards the complainant, which causes mental or psychological harm. The eight statutory illustrations are inclusive, not mandatory gateways. Each illustration retains its own subject and attached qualifiers (including serious invasion, property in close vicinity, animal-welfare effect, non-consensual disclosure to others, specified threat subject-matter and suicide/self-harm threat).

The Act-only model therefore keeps:
- the six principal conduct descriptors;
- the conjunctive direction-to-complainant and mental/psychological-harm requirements;
- eight separate illustrative constructors and their own qualifiers; and
- an optional illustration field, so a listed example is not required for the principal definition to qualify.

Where illustrative evidence is supplied, the separate well-formedness predicate checks its subject/qualifier consistency; that check is not silently converted into a mandatory illustration gateway.

## Act-only operative consumer

The typed predicate is consumed by the section 1 domestic-violence umbrella, which preserves the same complainant identity. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence.

Added a positive s 5(2) regression using degrading conduct towards the complainant, mental/psychological harm and no listed illustration. This proves the principal definition reaches the interim-order prima-facie evidence gateway without requiring an example.

**Attribution boundary:** the emotional-abuse typed facts do not supply a separate actor-identity field. No actor identity is invented; the DVA respondent direct-act/alleged-act qualification remains separately represented in the generic respondent link.

## Historical-version formalisation — 30 December 2026

The active module now separately represents the original Act 116/1998 definition: a pattern of degrading or humiliating conduct towards the complainant, with the original three repeated-conduct illustrations and the serious-invasion qualifier for obsessive possessiveness/jealousy. The original predicate does not import the later express mental/psychological-harm gateway. The substituted definition remains separately represented with six conduct descriptors, the express harm condition and eight inclusive illustrations. The original version is not silently treated as the current gateway; no commencement interval is inferred.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `fdf1a52613d7ee5555e1d38602f8877c1903bf34`. Exact-head full CI [52414710271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414710271) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted.


### Section 1 emotional/verbal/psychological abuse — historical text version restored — 30 December 2026

The source-first audit found that the existing Act-only module represented the substituted six-descriptor/eight-example definition but did not separately model the original Act 116/1998 pattern-based definition. Added a distinct original-version predicate requiring a pattern of degrading or humiliating conduct towards the complainant, with the original three repeated-conduct illustrations and the serious-invasion qualifier for obsessive possessiveness/jealousy. The original predicate does not acquire the later express mental/psychological-harm gateway. Added positive and negative pattern/direction regressions and illustration qualifier/subject tests; exposed the original three-example count in the Act-only core inventory. Corrected the section 1 exact-collation and A5 note to leave the Act 14/2021 substituted effective interval unresolved, rather than relying on excluded Proclamation R.117/2023. Initial inventory runs [52664614450](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52664614450) and [52664736215](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52664736215) exposed a proof projection error in the optional-illustration theorem; replaced the unnecessary simplifier step with direct projection in code commit `f4318e9b0e7fb24d31b19201b3ae701794059940`. Exact-head full CI [52665007255](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52665007255) passed all gates, including full Lean build and executable inventory. The historical-version model increment is accepted as bounded coverage; whole A5 and Stage 1 remain open. The current substituted consumer remains distinct from the historical predicate; no unsupported commencement date is assigned.
