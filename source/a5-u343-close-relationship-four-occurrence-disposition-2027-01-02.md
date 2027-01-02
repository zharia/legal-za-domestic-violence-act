# U-343 — close relationship four-occurrence disposition

**Date:** 2 January 2027  
**Status:** FOUR-OCCURRENCE MAPPING ACCEPTED; U-083 ALTERNATIVES NOW EXPLICIT; LEGAL HOLD REMAINS OPEN  
**DVA anchor:** s 1(1), definition of “close relationship”, and its two distinct definition consumers.

## 1. Occurrence inventory

The secondary consolidated-text index records four literal occurrences, all in s 1 definition text:

| Locator line | Source context | Disposition |
|---:|---|---|
| 128 | Definition “close relationship” — parent | The definition identifies a relationship between the complainant and another person, assessed by the court with regard to the listed criteria. |
| 141 | Definition “close relationship” — concluding phrase | The court may consider the relationship to be a close relationship. The phrase completes the parent after the five criteria; it is not an additional criterion. |
| 212 | Definition “domestic relationship”, paragraph (f) | Close relationship is one of six alternative domestic-relationship routes; this route additionally requires that the persons share or shared the same residence. |
| 496 | Definition “related person” | A close relationship with the complainant is the third alternative alongside family or household membership. The related-person route does **not** inherit the shared-residence condition belonging to domestic-relationship paragraph (f). |

There are no located operative-section occurrences outside s 1 in the secondary index. The consolidated transcription is a locator only; it is not treated as independent legal authority.

## 2. Active model and source-unit correspondence

The active DVA-only model is in `DVAActOnly/Relationships.lean`. The close-relationship definition is represented by five criterion constructors:
1. degree of trust;
2. each person's dependence on and commitment to the other person (one combined paragraph (b) criterion);
3. length of time the relationship has existed;
4. frequency of contact; and
5. degree of intimacy.

The source-unit parent and five children are mapped bijectively in `DVAActOnly/CloseRelationshipParentSourceUnit.lean` and the nested source-unit mapping module. The existing assessment binds the same complainant/other-person pair. U-369 parameterises the assessment under two readings: all five criteria considered, or one or more criteria considered. The compatibility alias retains the latter as a provisional default; neither reading requires positive evidence for every criterion. This does not resolve U-083.

The two definition consumers remain distinct:
- **Domestic relationship s 1(1)(f):** the close-relationship assessment is combined with the express shared/former-shared-residence condition. It is not a seventh route and does not alter routes (a)–(e).
- **Related person s 1(1):** the close-relationship route is an alternative to family or household membership and does not acquire a shared-residence requirement.

## 3. Primary-source and interpretation records

- `source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md`: enacted definition, hierarchy and legal-effect boundary.
- `source/stage1-section1-close-relationship-parent-source-unit-2027-01-02.md`: parent source-unit mapping.
- `source/stage1-section1-close-relationship-child-units-2027-01-02.md`: five criterion child-unit mappings and source/model bijection.
- `source/stage1-section1-domestic-relationship-source-units-2027-01-02.md`: six domestic-relationship routes and paragraph (f) boundary.
- `source/section-1-related-person-definition-audit.md`: three related-person alternatives and the no-shared-residence boundary.
- `source/dva-section1-domestic-relationship-route-consumer-audit-2026-12-29.md`: consumer and reserved legal issue.

**U-083 remains open.** The precise interpretation of “with regard to the following criteria” and the terminal “or” requires qualified legal determination. The existing non-empty-subset/court-evaluation model must not be promoted as settled law merely because it compiles. No cumulative all-five requirement or exclusive one-factor alternative is inferred.

## 4. Acceptance and remaining work

- [x] All four literal occurrences assigned to their exact s 1 definition context.
- [x] Definition parent and concluding phrase distinguished from the five criterion children.
- [x] Paragraph (b) retained as one combined criterion.
- [x] Domestic-relationship paragraph (f) shared-residence condition kept local to that route.
- [x] Related-person close-relationship alternative kept independent of shared residence.
- [x] Active DVA-only model and source-unit mappings identified.
- [x] Encode the two candidate consideration scopes, preserve the provisional default, and test both positive/negative boundaries under U-369.
- [ ] Resolve U-083 by qualified legal interpretation and record the adopted construction and its scope.
- [ ] Complete current-source/effective-interval reconciliation; independent legal review remains a whole-project release gate.

**Accounting:** U-343 accepts the bounded four-occurrence classification only. It does not close the A5 “close relationship” term while U-083 remains unresolved. A5 is **50/52 accepted; 2/52 open**.
