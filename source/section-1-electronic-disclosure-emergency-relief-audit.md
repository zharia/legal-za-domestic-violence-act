# Section 1 — electronic disclosure and emergency monetary relief

**Audit date:** 19 December 2026  
**Primary source:** Domestic Violence Act 116 of 1998, s 1(1), definitions of “disclose by means of an electronic communications service” and “emergency monetary relief”; official Justice consolidation updated to GG 48419 (14 April 2023), read with the Maintenance Act 99 of 1998.

## Electronic disclosure

The definition contains three routes:

1. Sending an electronic communication to its intended recipient or to any other person.
2. Storing an electronic communication on an electronic communications network where it can be viewed, copied or downloaded.
3. Sending or otherwise making available a link to an electronic communication stored on such a network where it can be viewed, copied or downloaded.

All routes must be disclosure by means of an electronic communications service. The accessibility condition applies to the stored-content and link routes; it is not an extra condition on the direct-send routes. The model preserves that distinction and tests the failure of the accessibility condition for storage.

## Emergency monetary relief

The definition has two legally distinct limbs:

- **Compensation:** monetary loss suffered before or at the time the protection order is issued, resulting from domestic violence. Enumerated heads are loss of earnings; medical, optical, dental and related expenses; relocation/accommodation; household necessities; education; transportation; and psychosocial services/counselling.
- **Maintenance:** maintenance of a child, person with a disability or older person in the complainant's care, where the respondent owes a duty of care, pending finalisation of Maintenance Act proceedings.

The model uses a closed type for the seven compensation heads and a separate maintenance beneficiary type. The two branches cannot be collapsed: compensation requires both the temporal and causation conditions; maintenance requires the care relationship, respondent's duty of care and pending maintenance proceedings. The tests include positive examples and negative causation/duty-of-care cases.

## Implementation and limits

DomesticViolence/Definitions.lean adds ElectronicDisclosureFacts, EmergencyCompensationFacts, EmergencyMaintenanceFacts and the disjoint relief-kind alternatives. DomesticViolence/Verification.lean tests the conditional branches. These predicates model the statutory definition only; they do not determine the quantum, reasonableness, evidential sufficiency or judicial exercise of a separate power to grant relief. Those remain matters for the relevant substantive section and adjudicator.

Official source: https://www.justice.gov.za/legislation/acts/1998-116.pdf


## Additional section 1 terms formalised in the next increment

The same source audit now also maps the “electronic communication” definition as an electronic payload disclosed through a qualifying DVA electronic communications service, preserving the statutory non-exhaustive payload list. The general “communication” definition has a separate non-electronic content type (letter, text, photo, video/audio recording or other means of imparting information/ideas) and expressly rejects an electronic communication. The “medical practitioner” term is explicitly tied to registration under the Health Professions Act 1974. Regressions cover simulated/manipulated images, non-electronic audio recordings, exclusion of electronic communications from the general communication definition, and the registration gate. See Definitions.lean and Verification.lean.


## Section 5B consumption of the defined electronic-disclosure concept — 20 December 2026

DVA s 1 defines disclosure by means of an electronic communications service through distinct sending, storage and link routes. The storage and link routes require the content to be stored on an electronic communications network and capable of being viewed, copied or downloaded; the sending routes do not inherit that accessibility condition. The predicate `IsDvaElectronicDisclosure` in `Definitions.lean` already preserves this distinction.

The s 5B(1) direction gateway concerns an electronic communication used to commit domestic violence and whether the respondent disclosed that communication. Added `Section5BElectronicDisclosureDefinitionLink` and its coherence/linked-permission predicates in `WholeAct.lean`. The linked route requires the section 1 disclosure predicate as well as the existing s 5B application, necessity and provider-capability gateway. It connects the gateway's electronic-communication proposition to the definition's electronic-communication fact without changing the underlying s 5B discretion or treating the provider's information as a judicial finding.

Verification adds a positive projection and negative boundaries for inaccessible stored content and a link to inaccessible stored content. The model deliberately leaves the s 5B necessity and provider-capability assessments as separate statutory inputs.

This is a bounded s 1 → s 5B cross-reference, not an exhaustive audit of every electronic-communication use in the Act, and it does not formalise the Electronic Communications Act itself. A5 remains partial.


**Verification:** exact verification-head CI passed in [run 50563883891](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/50563883891) for commit `ff9be56aa3a68c422e22368ecca80f487f4e636a`. The run includes the linked WholeAct implementation from `5427cb0d6b0c49a3967721745bbd4b64bd66581d`; whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory passed.


## Section 7(4) consumption of the defined emergency monetary relief — 23 December 2026

The DVA s 1(1) definition of “emergency monetary relief” is now connected to the s 7(4) order through Section7EmergencyReliefDefinitionLink in DomesticViolence/ProtectionOrders.lean. When the court orders relief, the linked record must identify and satisfy one of the two statutory alternatives: (a) compensation for a listed monetary loss suffered before or at issue of the protection order and resulting from domestic violence; or (b) maintenance for a child, person with a disability or older person in the complainant's care, where the respondent owes a duty of care, pending finalisation of Maintenance Act proceedings.

The link preserves the separate s 7(4) conditions that both parties' financial needs/resources are considered and that the order has the effect of a civil judgment of a magistrates' court. It does not compel the court to order relief: where no order is made, the typed relief evidence is not required. Regressions accept both defined branches, reject compensation without the domestic-violence causation condition, reject maintenance without the respondent's duty of care, reject an ordered relief record without a qualifying typed category, and preserve the no-order boundary.

Sources: DVA s 1(1), “emergency monetary relief”, substituted by Act 14 of 2021 s 2, GG 45824 printed folios 10–11, effective 14 April 2023 under Proclamation R.117 of 2023; DVA s 7(4), original Act 116 of 1998, GG 19537, printed folio 10. The s 1 exact Gazette collation is recorded in source/section-1-emergency-monetary-relief-emotional-abuse-exact-collation.md; the bounded s 7 amendment collation records that subsection (4) was not amended by Act 14/2021 s 13.

This is a definition-to-consumer link only. It does not determine quantum, evidential sufficiency, the merits of a court's discretion, actual maintenance liability, or the currency of the Maintenance Act. Those remain evidence/legal inputs and the separately tracked external-version dependency. A5 remains partial.


**Verification:** corrected exact-head Lean CI passed in [run 51377000145](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51377000145) for code head 35de430956d93198f1e84fd9e703c9bd6a352ca1. Pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake workspace resolution, full 74-target formalisation build and executable model inventory all passed. The preceding run 51376893928 caught an incorrect compensation constructor in the new regression fixture; that fixture was corrected, and the passing run is against the corrected exact code head.
