# Section 5B provider identity continuity — Act-only implementation note

Date: 24 December 2026

## Source boundary

This increment is grounded in section 5B of the Domestic Violence Act 116 of 1998, inserted by section 10 of the Domestic Violence Amendment Act 14 of 2021 (GG 45824, 28 January 2022), brought into operation on 14 April 2023.

Primary amendment instrument: https://www.justice.gov.za/legislation/acts/2021-014.pdf

The implementation below is confined to the Act and its amendments. It does not formalise regulations, prescribed forms, tariffs or administrative systems in this tranche.

## Statutory sequence represented

1. **Section 5B(1):** where a section 4 application exists, an electronic communication was used to commit domestic violence, and it is necessary to determine whether the respondent disclosed it, the court may adjourn and/or issue a direction to a provider believed able to furnish the particulars.
2. **Section 5B(2):** the court must direct service of the direction in the prescribed manner. If the court is satisfied that prescribed service cannot be effected, it may order service in the form and manner it specifies.
3. **Section 5B(3):** the information is due within five ordinary court days from service on the provider. The provider may apply by affidavit for a further five ordinary court days where it cannot furnish the information timeously, or for cancellation on one of the statutory grounds.
4. **Section 5B(6):** if a protection order issues, the court must at the same time issue the removal/disable-access order to the provider whose service hosts or discloses the communication.
5. **Section 5B(7):** after furnishing the information, the provider must electronically notify the respondent within 48 hours with the information furnished, direction reference number and issuing court address.

## New Lean contracts

- `Section5BDirectionProviderIdentityLink` links the provider believed able to furnish particulars, the provider named as direction target, and the provider identity represented as responding.
- `Section5BServiceProviderIdentityLink` ties completed service—and therefore the start of the response clock—to the provider actually named in the direction.
- `Section5BDirectionAndServiceProviderIdentityChain` joins the direction and service links, proving that the response clock belongs to the provider selected by the court. It deliberately does not force the separate hosting/disclosure provider under s 5B(6) to be the same entity.
- `Section5BRemovalOrderProviderIdentityLink` links the removal/disable-access order recipient to the provider whose service hosts or discloses the communication.
- Verification examples accept matching identities and reject a different direction target, a different served provider, and a different removal-order recipient.

These are correlation constraints. They do not establish that the provider's records are accurate, that the provider actually controls the service, that a communication was authored by a particular person, or that the information is admissible or true. Nor do they turn the court's section 5B(1) discretion into a duty to issue a direction.

## Verification status

The preceding section 6 lifecycle CI run 51663690246 failed only at the verification theorem projection in `DomesticViolence/Verification.lean:2460`; all proof-hole, Lake and Lean build stages had passed before the executable inventory stage was attempted. The projection was corrected in commit `428adf5551ce9a5d89401efb70ec1bcd36c3359f`.

Exact-head CI was triggered for the corrected section 6 code and for the subsequent section 5B implementation commits. The current combined code head must be checked before acceptance; no success is claimed in this note.
