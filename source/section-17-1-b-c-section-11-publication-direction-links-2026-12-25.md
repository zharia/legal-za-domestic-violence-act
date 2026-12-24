# Section 17(1)(b)–(c) — link publication offences to section 11 records

**Date:** 25 December 2026  
**DVA anchors:** s 17(1)(b)–(c), read with s 11(2)(a)–(b).  
**Amendment boundary:** Act 14 of 2021 s 17 substituted s 11(2), effective 14 April 2023. The original paragraph (b) covered “further information”; the substituted text removes “further”. The absolute identity-publication prohibition in paragraph (a) remains separate.

## Gap

The s 17(1)(b) offence model already required actual publication capable of identifying a party, and s 17(1)(c) already required an issued court direction and failure to comply. Those offence predicates were not joined to the same publication event/party or to the actual direction/court record in section 11. The latter also needed to preserve the original/substituted scope of the discretionary direction.

## Implementation

Added two distinct links in `DomesticViolence/Offences.lean`:

- `Section17IdentityPublicationLink` / `Section17IdentityPublicationLinkedOffenceCommitted`: joins the s 17(1)(b) offence to the section 11 versioned publication record, requiring the same publication identity and same affected-party identity, with actual identity-revealing publication.
- `Section17CourtDirectionBreachLink` / `Section17CourtDirectionBreachLinkedOffenceCommitted`: joins s 17(1)(c) non-compliance to the same issued s 11(2)(b) direction and court identity. It requires the interests-of-justice condition, a court satisfying `IsDvaCourt`, and the correct date-sensitive scope: before 14 April 2023, the direction must concern information further to the identity prohibition; from commencement, the substituted broader scope applies.

The two offences remain separate. The s 17(1)(b) absolute identity-publication route does not acquire the discretionary interests-of-justice test. The s 17(1)(c) route does not require an actual publication event where the offence is failure to comply with the direction.

## Regressions

For s 17(1)(b): positive same-publication/same-party case; negative mismatched publication, mismatched party and non-identifying publication.

For s 17(1)(c): positive post-commencement direction; negative mismatched direction, mismatched court, and pre-commencement direction outside the original “further information” scope; positive pre-commencement direction when that original scope condition is met.

## Verification

Code head: `dae4359c62dbbdf4de920ed420eaade3045c6ebb`. Exact-head CI pending. This closes only the identified s 17(1)(b)–(c) event/direction linkage; criminal proof, fault, evidential admissibility and independent legal review remain open.


## Exact-head verification — accepted bounded increment

Code head `dae4359c62dbbdf4de920ed420eaade3045c6ebb` passed exact-head full CI [51687464001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687464001), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This accepts the bounded s 17(1)(b) publication and s 17(1)(c) direction linkage only.
