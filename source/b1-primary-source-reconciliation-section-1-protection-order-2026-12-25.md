# B1 source hierarchy — section 1 “protection order” definition

**Review date:** 25 December 2026  
**Gate:** A1 source authority / B1 nested source-unit hierarchy  
**DVA anchor:** s 1(1), definition of “protection order”  
**Original source:** Act 116 of 1998, GG 19537, printed p. 6, s 1(iv); official Gazette page image inspected.  
**2021 disposition:** Act 14 of 2021 s 2 retains the definition without substantive amendment.

## Hierarchy

The definition is one retained, unnumbered parent at current working-text line 484. It contains a trailing, unnumbered contextual exclusion: an order under s 5 or s 6 is within the definition, but when the term is used in s 6 an interim protection order is excluded. The exclusion is a qualifier within the definition, not a separate sibling definition or a separately numbered paragraph.

## Legal-effect boundary

The definition is context-sensitive. The s 6 exclusion must not be generalised to s 5: an interim order issued under s 5 remains a “protection order” for provisions using the term in that context. Conversely, where s 6 uses the term, an interim protection order is excluded. Existing source note `section-1-institutional-repository-definitions.md` records the operative contextual distinction.

## Disposition

**B1 validated:** one retained definition parent with one trailing contextual-exclusion qualifier; no labelled child paragraphs. No Lean code changed.


## Act-only implementation update — 29 December 2026

The DVA-only context-sensitive definition is now formalised in DVAActOnly/ProtectionOrder.lean. It is consumed by the s 8(1) general-context warrant route and the s 6(5) final-order service route. The s 8 route accepts either interim s 5 or final s 6 orders outside s 6 context; the s 6(5) route requires a final s 6 order and rejects interim status. The prior implementation in DomesticViolence/ProtectionOrders.lean remains legacy mixed-scope coverage and is not counted as DVA-only. Exact-head CI [52417886500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52417886500) has passed the full Lean build; executable inventory is running.
