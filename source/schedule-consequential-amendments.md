# Schedule — consequential amendments to other enactments

**Primary source:** Domestic Violence Act 116 of 1998, section 20 and Schedule, inserted by section 27 of Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Base Act source:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

The Schedule contains four consequential amendment targets, all now separately represented in `DomesticViolence/Schedule.lean`:

1. **Criminal Procedure Act 51 of 1977, section 40(1)(q):** warrantless arrest ground where a person is reasonably suspected of committing a domestic-violence act as contemplated in section 1 of the DVA and the act constitutes an offence under any law. This is kept distinct from DVA section 3(1)/(2) arrest.
2. **Firearms Control Act 60 of 2000, Schedule 2 item 7(e):** adds orders under the DVA and Protection from Harassment Act 17 of 2011 to the relevant disqualification category.
3. **Protection from Harassment Act 17 of 2011, section 1(2):** a person who may apply for harassment relief under the DVA is not prevented from also applying under the PHA.
4. **Protection from Harassment Act, section 10(5)(a):** preserves the restriction on refusing PHA relief solely because other remedies are available where the complainant is not in possession of, or not in the process of applying for, a DVA harassment protection order.
5. **Superior Courts Act 10 of 2013, section 47(1):** DVA applications are excepted from the general summons/notice-of-motion restriction against a judge; subpoena service retains its separate consent requirement.

The statutory Schedule has four target enactments, with the Protection from Harassment Act amended in two provisions. The Lean inventory preserves four Schedule amendment categories, and the new predicates model the operative changes.

## Limitations

The external Acts are represented only at the DVA Schedule interface; their full current consolidated semantics and later amendments are not imported. A separate cross-statute version/commencement audit remains required. Regression examples are in `DomesticViolence/Verification.lean`; exact-code CI is pending.
