# DVA section 1 “child” — section 7(5)(c) and 7(6) safeguards — 28 December 2026

## Statutory anchors

- **s 7(5)(c):** where the complainant or related person is a child, the physical, home and work addresses of that person shall not be disclosed until a children's court inquiry into the matter has been held.
- **s 7(6):** if the court is satisfied that it is in the best interests of any child, it may refuse the respondent contact with that child or order contact on such conditions as it may consider appropriate.

The paragraph 7(5)(c) list is kept exact: physical, home and work addresses. It does not add study addresses or contact details, which are addressed elsewhere in s 7(5). The children's court inquiry is represented only as the event named by the DVA; no Children's Act inquiry procedure is imported.

## Implementation

Added `DVAActOnly/Section7ChildSafeguards.lean`, imported into `DomesticViolenceActCore.lean`.

### Section 7(5)(c)

`DVASection7ChildAddressNonDisclosureCompliant` requires the DVA under-18 predicate and a protected-person route:
- complainant identity equals the protected person's identity; or
- the DVA related-person evidence identifies the same complainant and related person and satisfies the DVA related-person definition.

Before the children's court inquiry is held, the physical, home and work addresses must remain undisclosed. Once the inquiry has been held, this particular s 7(5)(c) restriction no longer blocks disclosure; the model does not displace the separate s 7(5)(a)–(b) rules.

### Section 7(6)

`DVASection7ChildContactPowerQualifies` requires the DVA child definition, same child identity in the best-interests finding and contact decision, same respondent identity, and the court's best-interests satisfaction. The two statutory discretionary outcomes are enumerated: refuse respondent contact, or order respondent contact. Optional conditions are retained as an opaque reference; no conditions or external child-law test are invented.

## Regressions

- s 7(5)(c): positive complainant child with addresses withheld before inquiry;
- positive related-person child with same complainant/related-person identities;
- positive post-inquiry case where the s 7(5)(c) bar has ended;
- negative pre-inquiry address disclosure;
- negative mismatched related-person identity;
- s 7(6): positive refusal and contact-order routes;
- negative mismatched child identity, age 18 and absence of best-interests satisfaction.

## Verification

Code commits: `e3b1066a17270361e06390bbbba5b63e1576f881`, `63a5a536cf5433df9e48b24375903bdb24dd0842`, `d2542363817a5a07ca020928bdb99c0c0c39856f`, `dba05b3b2dac83cab6476dc877b49987e9a58759`.

The initial core run [52217810376](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217810376) caught two fixtures missing the newly introduced optional contact-condition reference. Those fixtures were completed. Exact-head full CI [52217987472](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217987472) passed at code head `dba05b3b2dac83cab6476dc877b49987e9a58759`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**

## A5 result

The child definition is now linked through the DVA's s 7(5)(c) address non-disclosure and s 7(6) child-contact powers. The child A5 audit remains partial pending source/version/effective-interval reconciliation and independent review. The DVA's s 18B(2) statutory minimum-topic command is now linked to the child definition, while actual directives and their content remain excluded. The s 19(1)(c) DVA beneficiary class is now linked to the under-18 definition and same-recipient age evidence; actual regulations and Legal Aid South Africa rules remain excluded.
