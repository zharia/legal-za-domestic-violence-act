# National Instruction 7/1999 V04.00 — operational formalisation

**Instrument:** R.3364, GG 48517, 4 May 2023.  
**Version:** V04.00, Consolidation Notice 06 of 2023.  
**Effective date stated in instrument:** 24 April 2023.  
**Length:** 57 pages; 21 numbered topics.  
**Official full text:** https://www.gov.za/sites/default/files/gcis_document/202305/domesticviolence7-1999.pdf

## Formalised operational clusters

The new `DomesticViolence/NationalInstruction.lean` module supplements the 21-topic index and selected SAPS incident-response structure already in `Instruments.lean`.

| Instruction topic | Formalised operational cluster |
|---|---|
| 6 — Station commander | Liaison with Social Development, Community Police Forum and local organisations; support-directory services, after-hours availability, fees and contacts; directory availability. |
| 7–9 — Complaint reception | Serious treatment of reports, information gathering for third-party reports, no turning complainants away, action under the Instruction, docket registration where a criminal charge is laid, no diversion from criminal process. |
| 10 — Scene security/private entry | Entry threshold and investigative purpose; audible demand and purpose notification; force only after refusal and only to reasonable necessity. The suspicion assessment is attributed to the SAPS member. This supplements section 3A. |
| 11–14 — Assistance | Shelter, medical-treatment enquiry and arrangements, Form 1 provision, explanation in chosen language where reasonably possible and language assistance steps. |
| 15(1) — Safety monitoring | Service within 24 hours, immediate complainant contact after respondent service, visits/contacts and observations, expiry report within 48 hours. |
| 15(2) — Weapon/firearm | Licence check after firearm seizure and relevant charge record where unlicensed. |
| 15(3) — Warrant breach response | Four statutory risk factors; arrest rather than notice fallback where respondent intoxication prevents notice being handed over. |
| 15(4) — Service | Electronic delivery proof attached/filed with return; return of non-service and Pocket Book record after reasonable unsuccessful locating steps. |
| 16 — Incident records | SAPS 508(a) record for every incident, irrespective of whether a criminal offence was committed; Domestic Violence Register update where required. |
| 17–18 — Misconduct reporting | Station/district/provincial monthly return chain by third/seventh/tenth working day; disciplinary outcome reporting within 48 hours of awareness. |
| 20 — Member involved | Same treatment as a member of the public; Pocket Book entry and commander notification when a member is respondent. |
| 21 — Implementation | Availability of instruction and station-command responsibility for implementation and member awareness. |

## Qualification

This is a substantive operational increment, but **not** a paragraph-by-paragraph formalisation of all 57 pages. Detailed station orders, every CSC response subparagraph, shelter transport and medical transport exceptions, full firearms procedures, all report data fields, implementation and disciplinary annexures, and all cross-references to other National Instructions remain open. The model does not replace or amend the Act; it represents operational obligations under the SAPS National Commissioner instrument.

Regression examples are in `DomesticViolence/Verification.lean`. Exact-code CI is pending.


## Topics 1–2 — paragraph-level source reconciliation

Topics 1(1)–(3) are now represented by a typed nine-proposition contextual record; no independent duty is inferred from background statements. Topic 2 has a conditional purpose predicate requiring clear direction to the responding member and an Act-compliance objective. Positive projection regressions cover the purpose relation; the source locators are printed p. 2. Topics 3–4 retain separate scope and cross-instrument-reference dispositions. This increment improves paragraph-level front-matter coverage only and does not close C8.
