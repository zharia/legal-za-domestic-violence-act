# Section 18B(2)(e) — complaint-subject definition links

**Date:** 25 December 2026  
**Source:** DVA s 18B(2)(e), inserted by Domestic Violence Amendment Act 14 of 2021, s 24; section 1 definitions of functionary, SAPS member and peace officer; incorporated external definitions under the SAPS Act and Criminal Procedure Act.

## Formalisation

The complaint-institution inventory already required separate coverage of complaints against functionaries, SAPS members and peace officers. This increment binds each route label to its corresponding qualification predicate:

- functionary → `IsFunctionary`;
- SAPS member → `IsDvaSAPSMember`;
- peace officer → `IsDvaPeaceOfficer`.

The links are exact equivalences. They do not assert that the three classes are mutually exclusive, nor do they collapse the separately named complaint subjects into one category.

## Regression coverage

- Positive equivalence for all three classes.
- Negative functionary-class substitution.
- Negative SAPS-member-class substitution.
- Negative peace-officer-class substitution.

The complaint-institution route inventory and its no-distinct-institution rule remain unchanged.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51697574325](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697574325) for code head `8e6ec22091fbf91e051c930e2c7a70bf6f306221`.