# Program Increment — Batch 7 (AR-061–AR-070)

**Status:** Accepted (1 January 2027)  
**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Predecessor:** Batch 6 AR-051–AR-060; exact-head full CI [53058166140](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53058166140) passed at code head `0df8392e944e0190ce0e980a9fed821c49f003cd`. Batch 6 source/semantic/reverse-traceability acceptance remains a separate gate.

## Objective

Complete AR-061–AR-070 with per-unit source/version and semantic review, positive/negative/boundary regressions, active-core composition, reverse traceability and exact-head full CI. Resolve U-145: reconcile the locator crosswalk, nested-source register and B1–B2 ActRule join rather than relying on aggregate row counts.

## Scope

| AR | Statutory scope | Principal modules |
|---|---|---|
| AR-061 | s 9(4) | Section9WeaponSeizure; Weapon |
| AR-062 | s 10(1)(a) | Section10Variation; ProtectionOrder |
| AR-063 | s 10(1)(a)–(b) | Section10Variation; ProtectionOrder |
| AR-064 | s 10(2) | Section10Variation; ProtectionOrder |
| AR-065 | s 10(3) | Section10Variation; ProtectionOrder |
| AR-066 | s 11(1)(a)–(b) | Section11AttendancePublication; ClerkConsumersSections7To13 |
| AR-067 | s 11(2)(a)–(b) | Section11AttendancePublication; ClerkConsumersSections7To13 |
| AR-068 | s 12(1)–(3) | Section12Jurisdiction; Section12ComplainantLink; Section12RespondentLink; Court |
| AR-069 | s 13(1) | Section13AlternativeService; Section13AlternativeServiceExecution; Section13ServiceAndFees; Section13ResidenceDefinitionLink; Section13SharedResidenceEndToEnd |
| AR-070 | s 13(2) | Section13ServiceAndFees; Section13FeeBeneficiaryDefinitionLink; Section13ResidenceDefinitionLink; ClerkConsumersSections7To13 |

## Candidate statutory-path denominator

The candidate crosswalk enumerates **47 paths** for this batch:
- s 9(4): 6 paths;
- s 10: 9 paths;
- s 11: 16 paths;
- s 12: 8 paths;
- s 13: 8 paths.

These are locator/canonical statutory paths, not yet an accepted count of distinct nested-register rows. The B1 crosswalk section for s 10–14 is headed "42 additional units" but its table contains 43 rows (s 10: 9, s 11: 16, s 12: 8, s 13: 8, s 14: 2). Resolve the discrepancy and its counting convention in U-145; do not silently force a denominator.

## U-145 — register and join reconciliation (CLOSED)

The 693-row nested-source register contains component roots for s 10, s 13 and most of s 11/s 12, while the 29 December locator crosswalk enumerates detailed s 10–13 paths. The register separately contains the s 11(1)(a) unnumbered proviso and s 12(1) unnumbered conclusion. The crosswalk maps source snapshot IDs to canonical statutory paths, but the corresponding detailed source-unit rows are not all visible in the nested register.

Work required:
1. Reconcile the 47 Batch 7 candidate paths against the source snapshot IDs, accepted canonical IDs, nested-register IDs and 720-row locator ledger.
2. Identify the exact 35 s 10–13 detailed units apparently absent from the nested register (excluding the four component roots and two separately registered unnumbered units); verify this arithmetic from the actual source rows before changing the register.
3. Determine whether each path requires a new nested-register row or is intentionally represented by a parent/group node; if grouped, document the explicit parent mapping and ensure no statutory operative condition is lost.
4. Reconcile the "42 additional units" heading against the 43 rows in its s 10–14 table and correct the heading/count or document the counting convention.
5. Reconcile the 676-row B1–B2 processing subset and 458 distinct IDs attached to 93 AR rows from its generator/input snapshot; preserve its status as a separate historical processing subset.
6. Update the 693-row register, locator crosswalk, source-unit inventory counts and aggregate plans only after the row-level join is proven. Do not claim 720/720 nested-register acceptance merely because 720/720 source paths have a primary-source locator.

## Semantic and model acceptance

- **s 9(4):** clerk notification to complainant/respondent, same final s 6 order, court and recipient identities; station commander receipt, authorisation-status determination, s 102 FCA fitness determination and notification to National Commissioner must remain separate.
- **s 10(1):** either complainant or respondent may apply; final s 6 order only; written notice to the other party and court; prescribed manner. Opposition within 10 days runs from service of the paragraph (a) notice and requires written grounds/facts.
- **s 10(2):** materially changed circumstances, good cause and proper service are cumulative; complainant-initiated application must be free and voluntary; preserve judicial discretion after all conditions.
- **s 10(3):** clerk sends prescribed notice to both complainant and respondent, bound to the same varied/set-aside order and court.
- **s 11(1):** closed attendance classes; separate maximum of three support persons for each party; court-permitted other attendee; interests-of-justice exclusion proviso; preserve the court's independent in-camera power.
- **s 11(2):** identity-publication prohibition is independent from the discretionary non-publication direction; law-report exception requires no names or identities of parties or witnesses.
- **s 12:** versioned complainant and respondent jurisdictional connections; cause-of-action alternative; no minimum period; nationwide enforceability; section 1 court-definition version remains independently carried.
- **s 13(1):** immediate ordinary service; personal hand service for the enumerated shared-residence documents; alternative service only where prescribed service cannot be effected; bind same actor, document and recipient.
- **s 13(2):** fee-assistance scheme beneficiaries, means-trigger, service-document identity and DVA-defined complainant/respondent beneficiary links.

## Acceptance checklist

- [x] U-145 row-level locator/nested-register join reconciled; 47/47 Batch 7 IDs unique and present; count convention explained.
- [x] Reconcile the separate 676-row B1–B2 historical input membership against the exact historical 686-row register snapshot; 676 unique input IDs, 10 exact exclusions, seven later-added IDs distinguished. The original generator executable is not present, so the record claims exact input reconstruction, not byte-for-byte generator execution.
- [x] All 47 candidate statutory paths mapped to a canonical unit, active module and proof/regression evidence.
- [x] Source/version operations and commencement holds reconciled against permitted Gazette instruments.
- [x] Every identified statutory alternative, mandatory step, discretion and identity join has positive, negative and boundary coverage, including U-146's corrected s 13(2) means trigger.
- [x] Active-core import reachability and reverse module-to-source traceability complete.
- [x] Exact-head full CI passed at `e490629da79882bdfac6d668d0650d6b7c83ae5c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53102778196)).
- [x] Update the source review, aggregate status, unresolved issues and completion progress. The separate 676-row historical processing-subset provenance remains open and is not a Batch 7 statutory-path acceptance blocker.


## U-146 — source-corrected means test; CLOSED

The initial court-appropriateness interpretation was source-inaccurate and is superseded. The retained s 13(2) text expressly requires assistance for complainants/respondents who lack means. The corrected model and passing exact-head CI are recorded in `docs/UNRESOLVED_ISSUES.md`.


## U-146 source correction

The retained s 13(2) text expressly requires State financial assistance for a complainant or respondent who does not have the means to pay fees of service under the Act. The earlier court-appropriateness/court-qualification model was source-inaccurate and is superseded. The corrected typed model represents the means condition, scheme coverage for both beneficiary classes, Act-service and payable-fee conditions, and same-party identity. It does not invent a court determination or an individual payment order. Exact-head CI pending.


## Batch 7 acceptance — 1 January 2027

**Accepted:** 47/47 AR-061–AR-070 statutory paths. The source review provides the forward source-to-module/predicate/regression map and reverse module-to-source map. U-145 is closed. U-146 is closed after correcting the s 13(2) means-test interpretation. Exact-head full CI passed at `e490629da79882bdfac6d668d0650d6b7c83ae5c` ([workflow 53102778196](https://github.com/zharia/legal-za-domestic-violence-act)).

The 676-row historical input membership is now independently verified against the exact 686-row snapshot; its input provenance is closed. The original generator executable is absent, so the repository does not claim to reproduce the original generator binary or runtime.


## Historical 676-row input provenance — CLOSED (1 January 2027)

The 29 December manifest has been independently checked against the exact historical snapshot commit `9702a29a13676f5b11770272186eaea76f0106c2`. The fetched historical register blob SHA equals the manifest's recorded `d3a7f82f9b4924e01e1d2082818430b380c84739`. The snapshot contains 686 unique rows; the manifest contains 676 unique input IDs; every input ID exists in the snapshot; the set difference is exactly the ten listed supplemental nodes. The 676 input categories reconcile to 35 component headings + 589 labelled candidates + 52 definition parents. The current register has 693 unique IDs, exactly seven later-added nodes beyond the historical snapshot, and all 676 historical input IDs remain present. No duplicates or missing IDs were found.

**Disposition:** historical input membership/provenance is closed. The original generator executable is not in the repository; this record proves the input set from the exact snapshot and deterministic category rule, not byte-for-byte reproduction of an unavailable generator binary. The current 693/720 source hierarchy and B1–B2 attachment manifests remain distinct inventories.
