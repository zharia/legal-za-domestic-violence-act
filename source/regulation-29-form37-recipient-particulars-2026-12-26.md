# Regulation 29 — Form 37 recipient particulars reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 29 at printed p. 283 and Form 37 at printed pp. 354–355.  
**Related Act provision:** DVA s 9(4)(a).  
**Lean:** DomesticViolence/RegulationSemantics.lean; regressions in DomesticViolence/Verification.lean.

## Form 37 field audit

The existing model already covered court district/sitting place, application number, complainant/respondent, station commander and police station, National Commissioner, final-order notification, order issue date/court, s 9(4) reference and clerk signature.

The field-level pass added the six recipient contact channels shown on Form 37: station-commander email, facsimile and telephone; National Commissioner email, facsimile and telephone. These use availability-conditioned predicates: an available channel must be recorded, but the model does not invent an address or number where none is available. The clerk's date field is also separately represented rather than being subsumed by the signature predicate.

## Regulation 29 workflow preserved

Regulation 29(1) requires notification as soon as reasonably possible and no later than 24 hours after issue of the final protection order, to the station commander of the station serving the area where the respondent resides, studies, carries on business or is employed, and to the National Commissioner. Regulation 29(2) requires service on both recipients under Regulation 32; after service, Regulation 29(3) requires the clerk to capture Form 37 and both returns of service on ICMS.

The existing identity model preserves the respondent-area-to-station selection and the distinct recipient identities, and the service model keeps the two recipient services and returns separate. The new Form 37 field predicates do not replace or relax those event, deadline, service or ICMS obligations.

## Verification

Added negative tests for omitted available station-commander email/fax, National Commissioner telephone, and clerk date. A positive test confirms that unavailable contact channels need not be fabricated. Code head 3d78f22c80f1e6a383e210ce2fa9bf74937b46fb; exact-head CI pending.

### Positive identity integrity

The Form 37 final-order notification workflow now rejects zero-valued canonical identities even when duplicated records agree. Positive checks cover the case, complainant, respondent, final order, station commander, police station, respondent-area basis, National Commissioner, clerk and Form 37. The existing area-relevant station-commander versus National Commissioner distinction remains. Exact-head CI pending.


### Exact-head CI acceptance — 26 December 2026

The Form 37 positive-identity regressions passed the pinned Lean build and executable model inventory in [run 51998406451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51998406451), code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`).

### Regulation 29 deadline precision — 26 December 2026

Regulation 29(1) requires the clerk to notify the area-relevant station commander and National Commissioner as soon as reasonably possible, but no later than 24 hours after issue of the final protection order. The deadline model has been upgraded from whole-hour timestamps to minute-resolution timestamps. The 24-hour bound is now 1,440 minutes; the independent "as soon as reasonably possible" requirement remains a separate compliance predicate. The positive fixture tests the exact 1,440-minute boundary, while negative regressions reject a notification one minute late and a timestamp before order issue. Documentary provenance now carries minute-resolution issue, notification, service and ICMS-capture times, retaining the requirement that service precedes capture. Statutory source: Government Gazette 48428, 14 April 2023, Regulation 29(1)–(3), pp. 15–16. Exact-head CI pending.


### Regulation 29 temporal provenance chain — 26 December 2026

Extended the source-evidence predicate to require a coherent event sequence: final-order issue ≤ Form 37 notification ≤ station-commander service and National Commissioner service ≤ ICMS capture. The source timestamps are joined to the notification event's issue/notification timestamps, and both service events must precede the shared capture. Negative regressions reject service before notification and capture before completed service. This temporal ordering complements (and does not replace) the 1,440-minute outer deadline and the independent "as soon as reasonably possible" requirement. Exact-head CI pending.


### Distinct recipient-notification artifacts — 26 December 2026 (superseded constraint)

The initial revision required different binary artifacts for the two recipient-specific notifications. **That constraint was superseded as over-restrictive:** the same Form 37 digital artifact may be included in both recipient-specific service packets. The accepted model retains two distinct service events, recipients, return records and return artifacts while allowing the common Form 37 artifact; see “Regulation 29 shared-document / separate-service precision” and its accepted CI entry below.


### Isolated recipient-artifact distinctness regression — 26 December 2026

Refined the negative test so it changes both the Commissioner's notification artifact identity and its service-packet identity to the station notification's artifact. The only violated condition is now the explicit distinct-artifact invariant, rather than a mismatch between an artifact and its own packet reference. Exact-head CI pending.


### Minute-resolution Regulation 29 verification accepted — 26 December 2026

The minute-resolution Regulation 29 deadline, exact 1,440-minute boundary, one-minute-late rejection, pre-issue rejection, and issue → notification → both recipient services → ICMS capture ordering passed the pinned Lean build, proof-hole checks and executable model inventory at code head `8e1acc0aaa7af40ada84fadcbb307be5924a2124` in [CI run 52014752963](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52014752963). The subsequent isolated distinct-recipient-artifact regression is a later change and remains under exact-head verification.


### Regulation 29 notification/return authenticity assessments — 27 December 2026

The provenance predicate previously required source-origin assertions for the two recipient-specific notification artifacts and their two distinct service returns, but did not require separate authenticity assessments for those four records. Added four explicit authenticity-assessment propositions: station-commander notification, National Commissioner notification, station return and National Commissioner return. Each is independently required by `Regulation29NotificationSourceEvidenceLinked`. Four negative regressions reject omission of each assessment. This is a documentary-review requirement; it does not itself authenticate external records or prove that either recipient was actually served.


### Regulation 29 ICMS capture artifact provenance — 27 December 2026

Added a positive ICMS capture artifact identity and a separately recorded artifact identity in the capture record to `Regulation29NotificationSourceEvidence`. The source-evidence predicate now requires both identities to be positive and equal, alongside the existing capture record identity, Form 37/final-order provenance, separate station-commander and National Commissioner notifications and returns, service-before-capture chronology, and the 24-hour notification bound. Added a negative regression for a capture-record/artifact mismatch. Exact-head CI pending.


### Consolidated CI verification — 27 December 2026

The following final code increments passed both the pinned Lean build and executable model inventory:
- Regulation 25 destination-artifact provenance: `33e11cbc40011ab3b3b0be31496cb3eccd305353`, run `52037961324`.
- Regulation 28 ICMS/docket artifact provenance: `94736f1457534c656b6f8b42385a376996887eab`, run `52038530277`.
- Regulation 29 ICMS capture artifact provenance: `69197084cc5e1c0e81569a353efdd24ed1d77562`, run `52038900250`.
- Regulation 30 Form 38 forwarded-copy origin: `30016ee931a73f970045469aea1371f72499978d`, run `52039163969`.
- Regulation 31 Form 39 party-copy origin: `52151788c1b7d337cc8937756a367291e385d006`, run `52039581080`.
- Regulation 33 register/system-capture artifact provenance: `d253d4dff8c65ae82218dc5f2f6c7df66c15f028`, run `52039717717`.

The corresponding source-note, ledger and completion-document commits also passed their recorded CI runs: Regulation 25 runs `52038015761`, `52038032294`, `52038055210`; Regulation 28 runs `52038584896`, `52038605347`, `52038628823`, `52038649714`; Regulation 29 runs `52038950617`, `52038971813`, `52038998800`; Regulations 30–33 runs `52039220662`, `52039238715`, `52039263951`, `52039769315`, `52039787860`, `52039814954`.

Intermediate semantics-only commits `d45ae86`, `da3b731`, `f1d181b`, `d06ecf3`, `b0c6c12` and `ac31b8f` were tested before their corresponding verification fixtures were added; their executable model-inventory failures were caused by the intentionally incomplete intermediate structures. The following fixture commits passed. In every case the Lean build passed, and the CI proof-shortcut scan passed; the intermediate inventory failures remain in Actions history. No `sorry`, admitted proof or proof-hole shortcut was added.


### Regulation 29 shared-document / separate-service precision — 27 December 2026

The earlier predicate required the station-commander and National Commissioner notification artifacts to have different artifact identities. That was too strong: Regulation 29 requires notification to two distinct recipients and service under Regulation 32, but does not require two different underlying digital files. The model now permits the same Form 37 artifact to be included in both recipient-specific service packets. Recipient identity continuity, separate service objects, separate service-return artifact identities and record identities, chronology, the 24-hour outer limit, and ICMS capture remain independently enforced. The former negative regression has been replaced by a positive shared-artifact regression. This preserves distinct legal service events without inventing a separate-file requirement. Exact-head CI pending.


### Exact-head CI acceptance — Regulation 29 shared Form 37 artifact

The corrected Regulation 29 model permits one Form 37 digital artifact to appear in both recipient-specific service packets while preserving the two recipients, two service events, separate returns and chronology. It passed the pinned Lean build, proof-hole scan and executable model inventory at code head `ffbfd6bb633dab862b56293ba05a689af9415264`, Actions run [52061108494](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52061108494). The preceding semantics-only commit `6c7c61ccf00cad58f9fef192be7ba424d35a6d93` failed inventory before the positive shared-artifact regression was added; the corrected fixture commit passed.


### Regulation 29 return-record identity in ICMS capture — 27 December 2026

The Regulation 29 source predicate already required separate positive station-commander and National Commissioner return-record identities, separate return artifacts matched to their ICMS references, and a recorded assertion that each return matched its service and ICMS capture. It did not explicitly bind each return-record identity itself to the ICMS capture record. Added `stationReturnRecordIdentityInICMSCapture` and `commissionerReturnRecordIdentityInICMSCapture`; each must equal its recipient-specific return-record identity, and the two return records remain distinct. Positive fixture updated. Negative regressions independently reject a mismatched station-return ICMS reference and substitution of the station return's record identity for the Commissioner's. This tightens record-level traceability without requiring separate ICMS capture events or distinct binary copies. Statutory basis: Regulation 29(3), which requires capture of Form 37 and both returns on ICMS. Exact-head CI pending.


### Regulation 29 recipient-specific service-event binding — 27 December 2026

Strengthened `Regulation29RecipientService` so each of the two services has explicit positive identities for its service event, intended recipient, Form 37 document, notification artifact and service-return record. `Regulation29NotificationSourceEvidenceLinked` now joins those fields to the actual station-commander and National Commissioner identities, the common Form 37 document, the corresponding recipient-specific notification artifact and the corresponding return-record identity. The two service-event identities must be distinct; the underlying Form 37 document may remain shared, preserving the earlier correction that the Regulation does not prescribe separate digital files. Positive hand and electronic service fixtures now carry the full identity tuple. Negative regressions reject assigning the Commissioner's recipient identity to the station service and reusing the station return record for the Commissioner's service. This closes a structural gap where two service objects existed but their own recipient and return identities were not part of those objects. The model does not prove real-world delivery or recipient receipt. Exact-head CI pending.


### Regulation 29 service-event regression coverage expanded — 27 December 2026

Expanded the negative regression set around the new service-event identity tuple. In addition to recipient substitution and return-record substitution, the suite now rejects reuse of one service-event identity for both recipients, a service event citing a Form 37 document other than the court-record document, and a service event citing a notification artifact other than the one in its recipient-specific packet. The shared-Form-37 positive case remains: a common document/artifact can be served to both recipients through two distinct events with two separate return records. Exact-head CI pending.


### Regulation 29 return timestamp consistency — 27 December 2026

Each recipient-specific `Regulation29RecipientService` now carries the service timestamp recorded in its return. Compliance requires this return timestamp to equal the service-event timestamp; the source-evidence chronology already binds that event timestamp to the notification and subsequent ICMS capture. Added a negative regression for a station-commander return whose recorded time differs from the service event. The positive fixtures cover the distinct hand and electronic service timestamps. This prevents a return from passing merely because it states that date/time was recorded while its actual recorded time is inconsistent with the event chronology. Exact-head CI pending.


### Exact-head CI acceptance — Regulation 29 service and return identity chain

The final Regulation 29 service/return refinements passed the pinned Lean build, proof-hole scan and executable model inventory. The recipient-specific service-event tuple (distinct event IDs; correct station-commander/National Commissioner recipient; common Form 37 document; recipient-specific notification artifact; and corresponding return record) plus the shared-Form-37 positive case and expanded negative regressions passed at code head `be18a6de40799fc18b43e1ee59528ad8c683bcba`, Actions run [52065433468](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52065433468). The subsequent return-time equality refinement passed at code head `ae65456f6900d3b403c48a3fe191628505a7f4ce`, run [52065695134](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52065695134). The return-record-to-ICMS capture join and its two regressions passed at `84c57f8b23d87060c8ac961bed3dc8db4adb6cde`, run 52064376262. Intermediate failures caused by incomplete fixture updates and an initially inconsistent shared-artifact positive case remain visible in Actions history; the corrected final code heads passed. The source audit now marks earlier distinct-binary-artifact assumptions as superseded rather than silently erasing that history.
