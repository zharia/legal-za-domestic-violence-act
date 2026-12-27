# DVA section 2A(1) designation routes — 27 December 2026

## Statutory anchor

Domestic Violence Act 116 of 1998, section 2A(1), inserted by section 4 of the Domestic Violence Amendment Act 14 of 2021 (commencement stated in the consolidated DVA source as 14 April 2023).

Section 2A(1) states that the Minister may, by notice in the Gazette, designate any other person:
- belonging to a class or category of persons; or
- who is in the employ of any class or category of entities,
as a functionary.

The section 1 definition of functionary expressly includes a person designated under section 2A(1).

## Formalisation

DVASection2A1DesignationRoute has two alternatives corresponding to paragraphs (a) and (b). DVASection2A1DesignationFacts records the Minister's designation, the selected statutory route and publication by notice in the Gazette. DVASection2A1DesignationValid requires the Minister's designation and Gazette notice. The route is represented by a closed two-constructor type, so the model cannot silently add a third designation basis.

DVASection1FunctionaryEvidence.additionalPersonDesignatedUnderSection2A1 now consumes these designation facts. The section 2A trigger therefore cannot treat an arbitrary designation proposition as sufficient.

## Regressions and inventory

- Positive: person belonging to a class/category of persons.
- Positive: person employed by a class/category of entities.
- Negative: no Gazette notice.
- Negative: no Ministerial designation.
- Core inventory records exactly two statutory routes.
- Executable inventory reports the same two-route count.

## Verification history

The first integration build failed because the existing section 2A fixture still supplied a Boolean proposition where the new designation-facts structure was required. The fixture was corrected to use the first statutory route. The second route and the two negative gates were then added. Exact-head CI for the corrected model and inventory is pending; no acceptance is claimed until the full build and executable inventory pass.