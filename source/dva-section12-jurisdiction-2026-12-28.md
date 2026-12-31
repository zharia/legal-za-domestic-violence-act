# Current Act section 12 — jurisdiction and nationwide enforceability

**Scope:** current amended Domestic Violence Act 116 of 1998, s 12(1)–(3). Superseded territorial bases and date-selected text versions are not model targets.

## Current statutory rules

- **s 12(1)(a):** jurisdiction may arise from the complainant's permanent residence, temporary residence, study, business or employment connection.
- **s 12(1)(b):** jurisdiction may arise from the respondent's permanent residence, temporary residence, study, business or employment connection.
- **s 12(1)(c):** jurisdiction may arise where the cause of action arose.
- **s 12(2):** no specific minimum period of residence is required to establish jurisdiction under paragraph (a) or (b). The rule applies to all complainant-side and respondent-side connections, not the cause-of-action route.
- **s 12(3):** every protection order made under the Act is enforceable throughout the Republic.

## Active current-only model

DVAActOnly/Section12Jurisdiction.lean contains exactly eleven current jurisdiction bases: five complainant, five respondent and cause of action. It has no historical text selector or original-only respondent-residence constructor. The court qualification is the current DVA s 1 definition only. The no-minimum-period predicate covers all ten party-side connections and excludes cause of action. The s 12(3) enforceability predicate is independent of the issuing court's territorial area.

DVAActOnly/Section12ComplainantLink.lean binds each complainant-side basis to the same person qualifying under the DVA s 1 complainant definition. DVAActOnly/Section12RespondentLink.lean does the same for each respondent-side basis and preserves the DVA complainant/relationship link. Section 4 application and capture-lifecycle models consume the current s 12 basis and court predicates.

## Source and interpretation boundary

The current consolidated s 12 text and Act 14/2021 s 18 amendment operation provide provenance. The effective interval remains unresolved under the permitted source boundary; this does not create an active historical alternative. External Magistrates' Courts Act jurisdiction rules are opaque and are not imported.

## Verification

Current-only rewrite committed on main. Exact-head full CI pending; do not mark the current-only s 12 tranche accepted until the full executable inventory passes.
