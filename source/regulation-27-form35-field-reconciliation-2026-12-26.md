# Regulation 27 — Form 35 prescribed-field reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 27 at printed p. 281; Form 35 at printed pp. 352–353.  
**Related Act provision:** DVA s 8(4)(a).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Enacted rule

Regulation 27(1) requires an affidavit on a form corresponding substantially with Form 35. Regulation 27(2) requires the affidavit to state that the respondent contravened a prohibition, condition, obligation or order; identify the specific provision; and state the manner or extent of contravention. Regulation 27(3)(a) requires the complainant to hand the affidavit, a certified copy of the protection order and the original warrant to the police. Under subregulation (3)(b), if the protection order and warrant are in electronic form, they need not be certified.

## Form 35 field inventory

The current model now represents the Form 35 content as separate predicates:

| Form 35 area | Lean predicate |
|---|---|
| Part A, §1 — complainant particulars | `identifiesComplainantParticulars` |
| §2 — protection-order date and issuing court | `identifiesProtectionOrderDateAndCourt` |
| §3 — respondent particulars | `identifiesRespondentParticulars` |
| §4 — breach date(s) and place(s) | `recordsBreachDates`, `recordsBreachPlaces` |
| §4 — specific breached term and full breach details | `identifiesContravenedProhibitionConditionObligationOrOrder`, `statesMannerOrExtentOfContravention` |
| §4 — reasons, if any, for believing harm may result | `recordsReasonsForBelievingHarmMayBeSuffered` |
| Attachments and forwarding | `attachesProtectionOrderCopyIndicatingTerms`, `attachesOriginalWarrantToAffidavit`, `identifiesPoliceStationToWhichDocumentsWereForwarded` |
| Deponent execution and Part B certification | `deponentSignatureAndDateRecorded`, `oathOrAffirmationCertificationComplete` |

The handover to police and the accompanying protection-order/warrant bundle remain separately represented by the Regulation 27(3) predicates. The electronic-form exception applies to certification, not to the requirement to provide the protection order and warrant.

## Verification

Added negative regressions for omitted breach dates, breach places, protection-order date/court, police station, deponent signature/date and oath/affirmation certification. Existing positive paper and electronic fixtures remain distinct. The source model does not treat a completed Form 35 as proof that the alleged breach actually occurred, nor does it establish the underlying s 8(4)(a) arrest decision.

**Code head:** `3b544ef12c188d740c5c98cce296a3f7fa442c2e`.  
**Exact-head CI:** run [51928035068](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51928035068), pending at the time of this audit.


## Optional harm-risk reasons and complainant-deponent condition

A further semantic review preserved two qualifications in the form. Part A is completed by the complainant, so the model now explicitly requires the affidavit to be made by the complainant. The reasons field is expressly qualified by **“if any”**; it is not a universal requirement to assert that harm is likely or that reasons exist. The predicate is conditional: where such reasons exist, they must be recorded; where none exist, the field may remain blank. Positive/negative regressions cover both branches.

Corrected code head `3317693a0f7b2cb9e7179629d9cbedb34c500bf6`; exact-head CI pending.


## Deponent-to-complainant identity continuity

The Form 35 Part A complainant-deponent requirement is now linked through the transaction identity model: the affidavit deponent identity must equal the complainant identity and must match the Form 35 and police-receipt copies. The source packet carries the same identity. A negative substitution regression rejects a different deponent in the police receipt. Code head `e07f2ed0df14417524a6da7a10365e73d7c31e18`; exact-head CI pending.


## Police receipt artifact provenance

The police handover receipt now has a distinct artifact identity and a matching identity in its receipt record, together with source-origin, authenticity-assessment and artifact/record-match predicates. The receipt remains separate from the Form 35 affidavit, the protection-order copy and the warrant. Negative tests reject a substituted receipt artifact and missing authenticity assessment. Code head `2af4c4f55e4bfca0dd05e6f8b7e83432bad56b42`; exact-head CI `51928976874` queued.


## 26 December 2026 — Typed field and identity expansion

The grouped Form 35 predicates above have now been supplemented by `Regulation27Form35Content`, a typed record with separate fields for:
- complainant particulars (surname, full names, ID/date of birth, home/temporary address, home/contact telephone, work address, work telephone and occupation);
- protection-order date/court and respondent particulars;
- breach dates, places, specific breached term and full manner/extent details;
- deponent signature/date; and
- each Part B commissioner question/answer, acknowledgement, deponent signature/mark in the commissioner's presence, sworn/affirmed place/date, and commissioner identity/designation/appointment area/work address.

The typed content carries positive identities for complainant, respondent, protection order, breached term, breach event and destination police station. These are joined to the existing Regulation 27 police-report identity packet. Regressions reject missing complainant work-address data, missing full breach details, missing conscience-answer evidence and a substituted breached-term identity.

The earlier grouped predicates remain as compatibility-level assertions and are not treated as substitutes for the new field-level record. The conditional “reasons, if any” rule and paper/electronic attachment distinction remain unchanged. The Form 35 field model does not establish the truth of allegations or actual occurrence of the breach.

The first compile attempt found that the Form 34 model's documentation comment had been left immediately before the new Form 34 content declaration; this was corrected by separating the section note from the declaration docstring. The first Reg 27 test placement also referenced a later fixture; it was moved after the fixture and a simplification theorem was added for the populated Form 35 content. Exact-head full CI is pending on the corrected code head.


## 26 December 2026 — Typed Form 35 content and identity provenance

The original grouped Form 35 predicates have been supplemented by a typed `Regulation27Form35Content` record. It separates the complainant's surname, full names, ID/date of birth, home/temporary address, home/contact telephone, work address, work telephone and occupation; the protection-order date/court and respondent particulars; breach dates/places, breached term and full manner/extent details; deponent signature/date; and each commissioner Part B question/answer and attestation field.

The typed record carries positive identities for the complainant, respondent, protection order, breached term, breach event and destination police station. The Regulation 27 identity predicate joins each to the corresponding identity in the existing police-report packet. Regressions reject missing complainant work-address data, missing full breach details, missing conscience-answer evidence and a substituted breached-term identity.

The model preserves the conditional “reasons, if any” requirement and does not infer that completing Form 35 proves the allegation or the occurrence of a breach. Paper and electronic order/warrant bundle rules remain distinct. The first two source revisions had declaration-comment and test-fixture ordering defects; the comments have been separated and the regression moved after its fixture. Current corrected source build passed; executable inventory is still running.


### Verification integration corrections

The older direct electronic-bundle Form 35 example now supplies `regulation27ValidForm35Content`, and its proof unfolds the new field-level predicate. This preserves the prior paper/electronic distinction while ensuring every Form 35 record carries the new field model. Corrected exact-head CI pending.


### Executable inventory correction

The source-evidence examples now unfold the typed Form 35 fixture so the identity equalities between the Form 35 and the police packet reduce explicitly. The composed Regulation 24 proof now retains the original service-compliance proof while extracting its service-occurrence and non-service facts. These are proof-script/fixture corrections only; no statutory condition was removed. Corrected exact-head CI queued.


### Inventory follow-up

Source-evidence proof contexts now explicitly unfold both the Form 35 content fixture and its compliance predicate. The previous inventory had reduced the fixture to its literal record but left the compliance predicate opaque; this is corrected without changing the field requirements.


### Prescribed field label

The Form 35 commissioner address field is named `commissionerBusinessAddressRecorded` in the model, matching the form's “Business Address” label rather than using the generic “work address” label. No substantive requirement changed.


### Identity-join proof correction

The positive Regulation 27 report-join proof now unfolds the shared Form 35 content fixture as well as the field-compliance predicate. This discharges the complainant, respondent, protection-order, breached-term, breach-event and police-station identity equalities against the packet. No model requirement changed.


### Electronic-bundle proof integration

The electronic-bundle compliance example now unfolds the typed Form 35 content predicate after applying the electronic delivery-mode record update. This keeps the same prescribed Form 35 fields mandatory in both paper and electronic paths.

### Positive identity integrity

The Form 35 identity join now requires positive case, protection-order, warrant, complainant, deponent, respondent, breached-term, breach-event and police-station identities. Matching zero-valued IDs are rejected even where every duplicated record agrees. Exact-head CI pending.


### Exact-head CI acceptance — 26 December 2026

The Form 35 field-level content, identity joins and paper/electronic regressions passed the pinned Lean build and executable model inventory in [run 51998406451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51998406451), code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`).

### Form 35 deponent-to-complainant identity — 27 December 2026

Form 35 Part A is expressly completed by the complainant. The typed content model now carries a distinct positive `deponentIdentity` and requires equality with `complainantIdentity`. The existing identity join also binds the content's deponent identity to the affidavit deponent identity already matched to the complainant and police receipt. A negative content regression rejects a substituted deponent. This is internal identity continuity, not external authentication of the person who signed.


### Regulation 27 police-bundle artifact separation — 27 December 2026 (superseded constraint)

The Form 35 source packet already identified four separate artifact roles: the complainant's affidavit, the protection-order copy, the original warrant and the police receipt. The initial revision required four pairwise-distinct binary artifact identities. **That constraint was superseded as over-restrictive:** multiple distinct legal documents may share one digital PDF/container. The accepted model instead requires distinct legal-document identities for the affidavit, protection-order document, warrant and police receipt, while permitting shared digital packaging; see the later “Legal-document identity versus digital packaging correction” and accepted CI entry below.

Added a negative regression that substitutes the protection-order artifact identity for the affidavit artifact in both the affidavit and police-receipt references; the source predicate rejects the collapsed packet. Existing paper/electronic bundle requirements, document identity joins, police-receipt provenance and party/breach identity continuity remain unchanged. The model checks documentary identity separation, not the truth of the underlying alleged breach. Code commit `33d9ab3467653242009620b9efa193bae3155c36`; verification commit `d18a917a297b97276d7cceb41fb9a32e35f843a2`. Exact-head CI pending.


### Exact-head acceptance — Regulation 27 police-bundle artifact separation

The four-way distinctness invariant for the Form 35 affidavit, protection-order copy, original warrant and police receipt passed the pinned Lean build, proof-hole scan and executable model inventory at code head `d18a917a297b97276d7cceb41fb9a32e35f843a2`, Actions run [52053171234](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52053171234). The paired semantics commit `33d9ab3467653242009620b9efa193bae3155c36` also passed run 52053130936. Documentation updates are being verified separately.


### Legal-document identity versus digital packaging correction — 27 December 2026

The preceding revision required four artifact IDs to be pairwise distinct. That could reject a legitimate electronic bundle in which multiple distinct legal documents are packaged in one PDF/container. The model now requires distinct positive document identities for the Form 35 affidavit, protection-order copy, original warrant and police receipt, while allowing a shared digital artifact/container identity where appropriate. The police receipt has its own document identity matched to its receipt record; the affidavit, order and warrant identities are separately required and cannot be collapsed. A positive regression permits a shared artifact container, and a negative regression rejects a substituted protection-order document identity even when its duplicated record field is changed to agree.


### Exact-head acceptance — Regulation 27 document identity and packaging precision

The final Regulation 27 source predicate requires distinct identities for the affidavit, protection-order document, warrant document and police receipt document while allowing shared digital packaging. The positive shared-artifact regression and negative document-identity substitution regression passed the pinned Lean build, proof-hole scan and executable model inventory at code head `cbb6b3b7a40de4d8041c01e95a013a55b3fc8a85`, Actions run [52054009777](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52054009777). The preceding semantics-only attempts failed before their verification fixture corrections; final exact-head verification passed.


### Regulation 27(2)(a) — express contravention statement in Form 35 — 27 December 2026

The typed `Regulation27Form35Content` model now requires `statesRespondentContravenedProtectionOrder`, separately from the fields that identify breach dates, places, the breached term and the full manner or extent of the contravention. This is deliberate: the prescribed Form 35 asks the complainant to state that the respondent contravened the protection order, then supplies particulars of that contravention. The positive fixture records the express statement; a negative regression rejects its omission even where all particulars remain present. The first exact-head run after the predicate change failed because the existing fixture had not yet been extended; the fixture and regression are now updated in commit `8f9fc2dee1d7bc4ed2b611d5963b436b47c35314`, and its CI run is being checked. The earlier successful run `52074638617` predates this new predicate and is not treated as verification of it.


### Form 35 commissioner signature — 27 December 2026

The official Form 35 certification block includes the Justice of the Peace/Commissioner of Oaths signature line, followed by full names, designation, appointment area and work address. The typed `Regulation27Form35Content` model now requires `commissionerSignatureRecorded` as well as the existing acknowledgement and commissioner particulars. The positive fixture already records the signature; added a negative regression rejecting an otherwise complete Form 35 certificate with that signature omitted. Source: Government Gazette 48428, Form 35 certification block (printed p. 352 / PDF page 87); the corresponding Form 34 certification block on the same official page independently supports the parallel Regulation 26 requirement. This verifies field presence, not signatory authenticity or qualification. Exact-head CI pending.
