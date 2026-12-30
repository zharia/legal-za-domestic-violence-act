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
