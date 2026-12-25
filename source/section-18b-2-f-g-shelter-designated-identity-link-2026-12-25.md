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