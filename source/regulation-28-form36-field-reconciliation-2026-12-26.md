# Regulation 28 — Form 36 prescribed-field reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 28 at printed p. 282 and Form 36 at printed pp. 353–354.  
**Related Act provision:** DVA s 8(4)(c).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Form 36 field reconciliation

The existing model already represented court/case, respondent, personal appearance, hearing place/date/time, the s 17(1)(a) charge, particulars of the alleged contravention, the member's handing certificate and the explanation certificate. The field audit added separate predicates for the Form 36 respondent particulars that were previously collapsed into a generic respondent-presence assertion:

- home address;
- sex;
- occupation/status; and
- identity number or date of birth.

It also separately represents the Form 36 warning that failure to appear as notified may result in conviction and a fine or imprisonment up to one year. The form's warning is not used to collapse the two statutory offence branches in regulation 28(3): failure to appear and failure to remain in attendance remain separate.

## Verification

Negative regressions reject omission of each respondent particular and the failure-to-appear warning. Existing notice/docket/clerk-copy and duplicate-notice identity joins remain unchanged. The discretionary warrant gateway continues to require satisfaction from the duplicate notice that the original was handed to the respondent and that either failure-to-appear or failure-to-remain is evidenced; issuing the warrant remains discretionary.

**Code head:** `4b1e438340cfbed21aec17187791dab78814cb9e`.  
**Exact-head CI:** run [51929398239](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51929398239), running at the time of this audit.

### Positive identity integrity

The Form 36/docket/duplicate-notice identity predicate now requires positive case, respondent, SAPS-member, hearing and notice identities. Regressions reject mutually matching zero case and notice identities, including the duplicated docket/clerk/ICMS records. This does not alter the discretionary nature of warrant issue or the separate failure-to-appear/failure-to-remain gateway. Exact-head CI pending.


### Exact-head CI acceptance — 26 December 2026

The Form 36 identity and zero-sentinel regressions passed the pinned Lean build and executable model inventory in [run 51998406451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51998406451), code head `f8c45f10ae81a3c8a7843fc4ec0b34dea13df5f0`).

### Form 36 clerk-copy dispatch artifact continuity — 27 December 2026

The source packet previously identified a distinct clerk-copy dispatch record and joined the notice identity to the clerk-copy identity, but did not identify the actual document and artifact carried by that dispatch. Added positive clerk-copy document and artifact identities. The dispatched document must be the same Form 36 notice document; the dispatch artifact must match its own dispatch-record identity, and a recorded artifact-match assertion is required. The copy artifact is not required to be identical to the original notice artifact: the model permits a distinct copy artifact while preserving document identity. Negative regressions reject a substituted dispatched artifact and a substituted document identity.


### Exact-head CI acceptance — Form 36 clerk-copy dispatch artifact

The Form 36 clerk-copy document/artifact continuity change passed the pinned Lean build, proof-hole scan and executable model inventory at code head `37a74823cba12db621287593a6fd6a4a29ab1cbd` in [run 52034193892](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52034193892). The earlier semantics-only run `52034155197` failed because it preceded the corresponding verification-fixture update; the subsequent exact code head passed.


### Regulation 28 operation-artifact provenance — 27 December 2026

The Form 36 notice source packet now carries artifact identities for the ICMS capture and prosecutor-docket filing, each paired with the artifact identity recorded by its own operation record. The linked predicate requires positive identities and exact pairwise agreement. This supplements (rather than replaces) the already distinct operation-record identities, Form 36/duplicate-notice source artifacts, clerk-copy dispatch artifact, respondent handing/explanation certificates, and duplicate-notice warrant gateway.

Positive fixture updated; negative regressions reject a mismatched ICMS artifact/record and a zero prosecutor-docket artifact identity. The model still does not establish that the real-world filing or capture actually occurred. Exact-head CI pending.


### Regulation 28 Form 36 certificate-to-notice provenance — 27 December 2026

The official Form 36 contains a single member certificate recording both that the original notice was handed to the respondent and that its contents were explained. The source model already represented the handing and explanation assertions separately, but their document identities were not joined to the Form 36 notice document itself. Added explicit document-identity references from each certificate assertion to the notice document and require both to resolve to the same Form 36 document filed in the docket. The positive fixture now models both certifications as parts of Form 36; negative regressions reject either certificate being attributed to a detached document. This does not require separate binary artifacts for the two certification assertions. Statutory/form source: Government Gazette 48428, 14 April 2023, Regulation 28(1)–(2), Form 36 certificate, printed pp. 18 and 354. Exact-head CI pending.


### Exact-head CI acceptance — Form 36 certificate-to-notice join

The new Form 36 source-document join passed the pinned Lean build, proof-hole scan and executable model inventory at code head `289b3e8ebb2681f60d0ff93a0b5c3e92bb97e230`, Actions run [52061503331](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52061503331). The semantics-only run `52061461045` failed inventory before its positive and negative verification fixtures were committed; the paired verification commit passed.


### Regulation 28(2)(b) clerk-copy dispatch evidence — 27 December 2026

The source-evidence model now records the delivery mode used in the dispatch record for the copy sent to the protection-order clerk, and requires it to match the mode selected in the Regulation 28 notice (`hand` or `electronic`). It also requires an explicit dispatch-completed proposition, in addition to the pre-existing dispatch record, notice-document/artifact joins and dispatch source-origin/artifact-match checks. Added independent negative regressions for a dispatch record that contradicts the selected mode and a record that exists but does not attest completed dispatch. The positive fixture uses electronic dispatch. This sharpens the evidentiary distinction between a prepared dispatch record and completed submission; it does not independently prove external receipt by the clerk. Statutory basis: Regulation 28(2)(b), which requires the SAPS member to submit a copy of the written notice to the protection-order clerk by hand or electronically. Exact-head CI pending.


### Regulation 28(2)(a) prosecutor-docket filing completion — 27 December 2026

Extended the same source-evidence distinction to the prosecutor's docket copy. A positive docket-filing record and a matching artifact were already required, alongside the filing day being no later than the hearing day; the model now also requires the record to attest that filing was completed. Added a negative regression showing that an extant record/artifact pair with `prosecutorDocketFilingCompleted = False` is insufficient. This is distinct from the clerk-copy dispatch in Regulation 28(2)(b): each obligation has its own record, completion proposition and artifact chain. The model still permits the filing day to be earlier than the hearing day, as the regulation requires filing on or before the hearing date. Exact-head CI pending.


### Regulation 28(2)(b) protection-order clerk recipient identity — 27 December 2026

The clerk-copy dispatch source record now carries both a positive identity for the protection-order clerk and the recipient identity recorded in the dispatch. Compliance requires those identities to agree. Added a negative regression rejecting a completed, correctly routed dispatch whose recorded recipient is a different person/office. Together with the preceding mode-consistency and dispatch-completion requirements, this makes the evidence identify what was sent, how it was sent, to whom it was sent, and whether dispatch was completed. It does not purport to prove external receipt or reading. Exact-head CI pending.


### Regulation 28 protection-order clerk identity in the integrated notice join — 27 December 2026

The integrated `Regulation28IdentityLink` now carries a positive protection-order clerk identity and a separate copy of that identity in the clerk-copy dispatch. `Regulation28IdentityLinked` requires equality between those two values. The source-evidence predicate now also requires the clerk identity recorded in the dispatch evidence to equal the identity already present in the integrated notice join, in addition to matching the dispatch recipient. This closes the previous gap in which a positive clerk identity could be asserted only inside the detached source record without being part of the notice's core identity chain. Added negative regressions for a zero clerk identity, a substituted identity in the dispatch-side join, and a dispatch recipient substituted together with the detached source identity. Existing positive fixture updated. This is an identity-continuity check; it does not establish that an external clerk actually received or read the copy. Exact-head CI pending.


### Regulation 28 hearing-day provenance and deadline binding — 27 December 2026

The typed `Regulation28Form36Content` now carries the calendar day of the hearing stated in Form 36, and completeness requires a positive hearing day. The source-evidence predicate requires its `hearingDay` to equal the day carried by the actual integrated Form 36 notice before applying the Regulation 28(2)(a) condition that the prosecutor-docket filing day is on or before that hearing day. Added a negative regression in which docket filing is still before the source record's claimed hearing day, but that claimed day differs from the Form 36 hearing date; the evidence is rejected. This closes a chronology loophole in which the deadline comparison could be internally true while being measured against a date detached from the notice served on the respondent. The model retains day-level granularity for the filing deadline; Form 36's time and place remain checked by its prescribed-content proposition. Exact-head CI pending.

### Regulation 28 clerk identity refinement — exact-head verification

The integrated clerk-identity join and its regressions passed the full verification pipeline at code head `d502536f0942de780b7f59fa06f694e983ce6cf6`, Actions run [52124058843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124058843). The Lean build, proof-hole scan and executable model inventory all passed. Earlier failed runs `52123284511` and `52123366609` exposed, respectively, incomplete fixture population and a regression aimed at the identity-link record rather than the integrated notice object; the corrected tests now exercise the intended predicate. Those failures remain in Actions history.


### Regulation 28 prosecutor-docket destination identity — 27 December 2026

The Regulation 28 integrated identity link now carries a positive identity for the prosecutor's docket and a separate docket identity in the filing record. The core identity predicate requires these values to agree. The source-evidence predicate independently joins the docket identity in the filing evidence to both the integrated identity and the filing-record reference. Added negative regressions for a missing docket identity, a mismatched docket identity in the integrated filing-record join, and a source/record pair that consistently names a different docket from the one already established by the integrated notice. The existing positive source fixture identifies one prosecutor docket throughout. This formalises the destination of the Regulation 28(2)(a) filing obligation; it does not establish that the prosecutor personally read or acted on the filed copy. Exact-head CI pending.


### Exact-head verification — Regulation 28 clerk and prosecutor-docket identity chain — 27 December 2026

The Regulation 28 clerk identity join and prosecutor-docket destination identity refinement passed the complete verification pipeline. The integrated clerk identity, dispatch recipient and source record passed at `d502536f0942de780b7f59fa06f694e983ce6cf6`, Actions run [52124058843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124058843). The prosecutor docket identity, its filing-record reference and the three negative regressions passed at code head `8f856491ae1fb955ef750cf98c8cb813df2a2043`, run [52124950898](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52124950898). The associated audit, ledger, completion-progress and README commits also passed CI (runs 52125033067, 52125069061 and 52125142843). All required stages passed: patch checks, proof-hole scan, pinned Lean build and executable model inventory. The semantics-only intermediate run `52124855178` failed inventory because the new fields had not yet been populated in the positive verification fixtures; the subsequent fixture commit passed. Earlier failed identity-test and fixture iterations remain visible in Actions history.


### Regulation 28 Form 36 case/respondent identity continuity — 27 December 2026

The typed `Regulation28Form36Content` now carries positive `caseIdentity` and `respondentIdentity` values. Form 36 completeness requires both, and the integrated identity predicate requires the Form 36 case identity to equal the case joined across the notice, prosecutor docket and clerk copy, and the Form 36 respondent identity to equal the respondent joined across the notice, handing certificate and duplicate notice. Added independent negative regressions that substitute the Form 36 respondent or case while leaving the rest of the integrated packet unchanged. This closes a gap where Form 36 could be individually complete and the surrounding records internally consistent, yet the form itself could name a different case or respondent. The positive fixture now carries the same case/respondent identities across the form and packet. Exact-head CI pending.


### Regulation 28 conviction-to-penalty sequencing — 27 December 2026

`Regulation28SentenceLawful` now requires a conviction if either a fine or imprisonment is imposed, and requires a conviction to be accompanied by a fine, imprisonment or both. The one-year maximum imprisonment condition remains independent. Added a positive no-conviction/no-penalty case and a negative regression rejecting a penalty imposed without conviction. This makes the model reflect the Regulation 28(3) wording that liability to the prescribed penalty follows conviction, rather than merely limiting imprisonment duration after conviction. No fine ceiling is inferred because the subregulation specifies none. Exact-head CI pending.


### Regulation 28 sentencing model correction — 27 December 2026

The initial conviction/penalty biconditional has been superseded. On review, it imposed an unsupported requirement that every conviction must result in a fine or imprisonment. The corrected `Regulation28SentenceLawful` instead requires any fine or imprisonment to follow a conviction, while retaining the maximum one-year imprisonment ceiling. It does not invent a mandatory minimum sentence or require a particular sanction merely because a conviction occurred. Added a positive regression for conviction without an imposed fine or imprisonment, alongside the existing negative penalty-without-conviction case and the no-conviction/no-penalty case. The earlier biconditional implementation and its over-strong interpretation remain visible in commit history; the current model is the corrected, narrower invariant. Exact-head CI pending.
