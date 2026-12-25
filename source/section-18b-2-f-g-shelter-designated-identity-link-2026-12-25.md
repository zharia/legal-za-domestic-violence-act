# Section 18B(2)(f)–(g) — shelter designation and service-scope identity link

**Date:** 25 December 2026  
**Source:** DVA s 18B(2)(f)–(g), inserted by Domestic Violence Amendment Act 14 of 2021, s 24; exact Gazette collation in `source/sections-18a-18b-exact-gazette-collation.md`.

## Formalisation

The shelter model now attaches each service scope to a shelter identity. Service-standard and minimum-condition records carry the same shelter/scope pair. The directive's designated-accredited-shelter class is represented as an explicit qualification predicate, and every service scope must belong to that class.

Consequently:
- a standard for another shelter cannot satisfy the service scope;
- a minimum condition for another shelter cannot satisfy the service scope;
- a service scope attached to a shelter outside the designated-accredited class is rejected; and
- standards and minimum conditions remain separate, independently required records.

## Boundary

Shelter and scope identities are correlation keys, not proof of real-world accreditation or service delivery. The designated-accredited-shelter predicate remains an external qualification input. No accreditation threshold, substantive service category, staffing ratio, capacity rule or minimum-condition content is invented.

## Regression coverage

- Positive: a service scope attached to a designated shelter, with its own standard and minimum condition.
- Negative: standard missing, minimum condition missing, orphan scope, unspecified standard content, missing designation and non-designated shelter.
- The model preserves the prior distinction between statutory content requirements and external evidence that any shelter is actually accredited.

## Verification

Exact-head full CI pending.

## Section 18B shelter coverage predicate refinement (25 December 2026)

The first identity-linked implementation used proposition-level list membership inside Boolean list folds; Lean could not synthesize the required decidability for the record expressions. The coverage predicates now use explicit Boolean pairwise identity comparisons using Nat equality with List.any/List.all. The substantive contract is unchanged: every standard and minimum-condition record must correspond to a declared shelter/scope pair, and every declared pair must have at least one record of each kind. Additional regressions reject cross-shelter substitution and orphan standards, alongside the existing missing-record, mismatched-scope, unspecified-content and non-designated-shelter cases. Exact-head full CI pending.

## Predicate implementation refinement

The first implementation used proposition-level list membership inside Boolean folds. Lean did not synthesize the needed Decidable instances for the record expressions. The final implementation uses Boolean Nat identity comparisons with List.any/List.all, preserving the bidirectional coverage requirement. Regression coverage additionally rejects cross-shelter substitutions and orphan standards. Exact-head full CI pending.
