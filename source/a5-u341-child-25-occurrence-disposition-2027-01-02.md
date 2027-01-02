# U-341 — child 25-occurrence classification and consumer reconciliation

**Date:** 2 January 2027  
**Status:** BOUNDED OCCURRENCE CLASSIFICATION RECORDED; A5 TERM CLOSURE REMAINS OPEN PENDING EFFECTIVE-INTERVAL AND SOURCE ACCEPTANCE  
**DVA anchor:** s 1(1), definition of “child”; operative uses in ss 2A, 2B, 4, 5, 7, 18B and 19.

## 1. Occurrence inventory

The secondary consolidated-text locator records 25 exact singular-string occurrences. A separate inflection scan found four additional “children” matches (29 lexical locators in total):

| Context | Hits | Disposition |
|---|---:|---|
| Preamble | 1 | Non-operative preamble text; not a defined-term consumer. |
| s 1 definitions | 9 | Definition text and references embedded in other definitions; classify against the relevant parent definitions, not as nine independent operative duties. |
| s 2A | 1 | Protected-person/reporting context; child status is a protected-class condition only where the statutory route invokes it. |
| s 2B | 1 | Report/protected-person context; the child class remains distinct from reporter and recipient identity. |
| s 4 | 4 | Child-in-care complainant extension and independent child application-capacity route; preserve the distinction between primary complainant qualification and the child applicant's own capacity. |
| s 5 | 2 | Child-welfare investigation routes; the affected child and investigation subject must be the same child and under 18 only when the court orders the relevant investigation. |
| s 7 | 4 | Child-related protection/address/contact routes; age evidence is conditional on the child route and identity-bound to the protected child. |
| s 18B | 2 singular + 1 plural | Child-service class in departmental directives; the plural “affected children” in s 18B(2)(d) is also an operative child-class use and is covered by the three-topic child-class link, not a separate individual case record. |
| s 19 | 1 | Child recipient alternative in the legal-aid scope model; recipient identity and age evidence are linked only on the child branch. |

The four additional plural-form matches are: (1) the Preamble's “women and children” (non-operative context); (2) s 5(1A)(b)'s “Children's Act” (opaque external-Act reference, not a DVA-defined-term use); (3) s 7(5)(c)'s “children's court inquiry” (institutional reference, not a new child-age condition); and (4) s 18B(2)(d)'s “affected children” (operative child class, already included in the three child-related minimum topics and covered by `DVASection18BChildTopicCoverageForDVAChildClass` in `DVAActOnly/Section18BDirectives.lean`).

The locator counts are discovery evidence, not an authoritative legal denominator. The current consolidated text remains a locator; each statutory context is reconciled through the primary-source section collations listed below.

## 2. Definition and semantic boundary

The current s 1 definition is “a person under the age of 18 years”. The existing typed predicate is `IsChild ageInYears := ageInYears < 18`. The strict boundary is preserved: age 17 qualifies; age 18 does not. The definition does not itself create an application right, representative appointment, protection-order entitlement or reporting duty. Those consequences arise only from the separate operative provisions and their own conditions.

The definition was substituted in Act 14 of 2021, s 2. Section 28(1) makes the relevant commencement proclamation-dependent. Under the repository's binding DVA-only source restriction, proclamation contents cannot be used to supply an effective date. The effective interval therefore remains unresolved; this is not silently cured by the consolidated transcription or by compilation.

## 3. Consumer map

| DVA use | Existing typed consumer | Required boundary |
|---|---|---|
| s 1 definition | `DVAActOnly/ChildSourceUnits.lean` | Exact under-18 equivalence and age-18 rejection. |
| s 1 complainant child-in-care route | `DVAActOnly/Complainant.lean`, `ComplainantSourceUnits.lean` | Child is in the primary complainant's care and under 18; primary complainant's own qualifying status remains necessary. |
| ss 2A–2B | `DVAActOnly/Reporting.lean` | Protected child status does not identify or qualify the reporter by itself; reporter, protected person and recipient remain distinct. |
| s 4 | `DVAActOnly/Complainant.lean` and the section 4 application model | Distinguish child-in-care complainant route from s 4(4) “any child” capacity; the latter permits personal application or application by another person on the child's behalf without importing s 4(1)'s complainant test. |
| s 5 | `DVAActOnly/Section5ChildInvestigation.lean` | Child identity and age are linked to the investigation subject only when the statutory investigation trigger is present. |
| s 7 | `DVAActOnly/Section7ChildSafeguards.lean` | Child age and protected-address subject identity are joined only when the child route is asserted. |
| s 18B | `DVAActOnly/Section18BDirectives.lean` | Child-service class corresponds to the DVA child predicate; no individual child record is required to prove the class. |
| s 19 | `DVAActOnly/Section19Regulations.lean` | The child recipient branch requires same-recipient age evidence; other recipient alternatives do not inherit the child test. |

## 4. Primary-source reconciliation

- s 1 definition: `source/b1-primary-source-reconciliation-section-1-child-2026-12-24.md` and its cited Act 14/2021 s 2 Gazette collation.
- ss 2A–2B: `source/b1-primary-source-reconciliation-sections-2-to-3a-2026-12-24.md`.
- ss 4 and 4A: `source/b1-primary-source-reconciliation-sections-4-and-4a-2026-12-24.md` and `source/section-4-exact-gazette-collation.md`.
- ss 5 and 5A: `source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md`.
- s 7: `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`.
- s 18B: `source/b1-primary-source-reconciliation-section-18b-2026-12-24.md`.
- s 19: `source/b1-primary-source-reconciliation-sections-19-and-19a-2026-12-24.md`.

The source notes provide section-level Gazette reconciliation. The 25 lexical hits have been assigned to these source-reconciled contexts, but this record does not claim a fresh Gazette image review for each hit or resolve the commencement interval.

## 5. Acceptance and residuals

- [x] All 25 singular exact-string hits and four additional plural-form matches assigned to their statutory or non-operative contexts.
- [x] Existing definition predicate and strict age boundary identified.
- [x] Operative consumer families mapped without collapsing distinct statutory roles.
- [x] Conditional s 5 and s 7 child routes distinguished from unconditional definition use.
- [x] s 18B class-level use, including “affected children” in s 18B(2)(d), distinguished from individual case evidence.
- [x] s 19 recipient branch distinguished from the other recipient alternatives.
- [ ] Reconcile each hit to the exact current primary-source paragraph and record any discrepancy against the permitted source manifest.
- [ ] Resolve the Act 14/2021 s 2 effective-interval question without importing the excluded proclamation.
- [ ] Complete exact-head and reverse-traceability acceptance for every consumer route where the existing evidence is not already covered by an accepted code gate.

**Accounting:** U-341 records a complete bounded 25-hit classification and existing consumer map. It does not close the A5 “child” term or increase the accepted-term numerator while the exact source/effective-interval and per-use acceptance gates remain open. No external child-law definition is imported.


## U-364 — paragraph-level source reconciliation — 2 January 2027

U-364 adds the paragraph-level map for every U-341 locator, including the Preamble and s 1 definition contexts, ss 2A–2B, s 4(3)(b)(i)/4(4), s 5(1A)(a)–(b), s 7(5)(c)/7(6), s 18B(2)(a), (b), (d), and s 19(1)(c). It distinguishes singular-substring and plural-form search classes and does not add overlapping hits into a false occurrence denominator.

The existing B1 primary-source collation records are reused. No fresh Gazette image review or effective date is claimed. U-364 closes the paragraph locator layer only; the Act 14/2021 s 2 proclamation-dependent effective interval and consumer-by-consumer reverse acceptance remain open. The A5 numerator remains **47/52**.
