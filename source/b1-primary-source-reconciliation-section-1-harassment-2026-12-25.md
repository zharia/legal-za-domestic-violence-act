# B1 primary-source reconciliation — section 1 “harassment” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “harassment”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed pp. 10–12  
**Commencement:** 14 April 2023 under Proclamation R.117/2023  
**Status:** source hierarchy and paragraph mapping reconciled; paragraph (a) belief-clause scope remains open under U-078. A later audit correction on 27 December 2026 withdraws an erroneous vested-interest alternative previously attributed to paragraph (g).

## 1. Canonical source hierarchy

Canonical parent: `DVA:s1-def:L361:harassment`.

The definition is one unnumbered parent with nine top-level paragraphs:
- (a) unreasonable following/watching/stalking/pursuing/accosting, or loitering near a relevant place; paragraph (a) has children (i) and (ii);
- (b) repeated contact by electronic communications service; children (i) and (ii) state “whether or not” a conversation ensues or information is conveyed;
- (c) repeated sending/delivery of packages, communications or objects, or leaving them where they may be found/brought to the complainant's attention;
- (d) unauthorised access to a complainant's communication **or** electronic communication;
- (e) monitoring/tracking without consent;
- (f) unauthorised entry into an exclusive part of a joint residence **or** other property of the complainant;
- (g) unreasonable interference with property exclusively used by or in the possession of the complainant;
- (h) disclosure to, or causing receipt by, the complainant, with one of three statutory effects; children (i)–(iii);
- (i) disclosure/making available to another person, with one of four statutory effects; children (i)–(iv).

Paragraph (a) has two children; paragraph (b) has two “whether or not” clarifiers; paragraph (h) has three effect alternatives; paragraph (i) has four effect alternatives. These are contextual parent-child relationships, not a flat list of siblings.

## 2. Semantic mapping

`HarassmentMechanism` has distinct constructors for the ten operative routes, preserving the paragraph (a) alternatives and paragraphs (b)–(i). `HarassmentQualifiesUnder` preserves:
- unreasonable conduct and the explicit belief condition for the loitering route;
- related-person targeting only for paragraph (a), with the related-person definition linked to the same complainant;
- repeated electronic-service contact without requiring a conversation or information transfer, because the text says “whether or not”;
- the separate repeated-delivery and placement alternatives;
- communication identity/event matching and electronic/non-electronic content distinctions;
- the no-consent condition for monitoring/tracking and entry;
- the three paragraph (h) effects and four paragraph (i) effects.

The disputed scope of paragraph (a)'s trailing belief clause remains explicit in `HarassmentParagraphABeliefScope`. The default reading is retained, but U-078 preserves the alternative “loitering only” reading pending independent legal interpretation.

## 3. Corrections from the element audit

Paragraph (f) has two distinct entry alternatives: an exclusive part of a joint residence, or other property of the complainant; both require absence of permission. Paragraph (g), by contrast, has one property-nexus formulation: property exclusively used by or in the possession of the complainant, together with unreasonable interference. The earlier assertion that paragraph (g) also covers property in which the complainant has a vested interest was erroneous and is withdrawn. That wording belongs to a separate DVA definition and must not be imported into harassment. The exact substituted wording is reproduced in `source/section-1-harassment-intimidation-physical-abuse-exact-collation.md`.

The paragraph (f) alternatives and the single paragraph (g) property nexus are represented distinctly in the new Act-only module. This source correction does not resolve U-078.

## 4. Acceptance

- [x] Validate one definition parent, nine top-level paragraphs and all nested Roman children.
- [x] Preserve paragraph (b)'s “whether or not” clarifiers without turning them into required events.
- [x] Preserve communication/event identity and electronic/non-electronic distinctions.
- [x] Preserve the paragraph (a) belief-scope ambiguity as an explicit parameter.
- [x] Split paragraph (f)'s joint-residence/other-property alternatives.
- [x] Preserve paragraph (g)'s exact property nexus: exclusively used by or in the complainant's possession; no additional vested-interest alternative.
- [ ] Exact-head full Lean CI, including executable model inventory, for the new Act-only module.
- [ ] Resolve U-078 through independent legal interpretation.
- [ ] Complete the remaining A5 consumer and cross-reference review.

**This closes the source hierarchy and two bounded element corrections only. It does not close U-078, A5, B1 or the Act as a whole.**


## U-265 source-unit mapping — 2 January 2027

The section 1 harassment parent has nine top-level paragraphs and eleven nested Roman units: (a)(i)–(ii), (b)(i)–(ii), (h)(i)–(iii), and (i)(i)–(iv). The nine top-level units map to the nine paragraph constructors; paragraph (a) maps to two operational mechanisms, yielding ten mechanisms overall. Nested units map to their distinct route, non-requirement clarifier or disclosure-effect inventory.

The unresolved paragraph (a) trailing belief-clause scope remains represented by both existing readings and is not decided by this source mapping. This preserves U-078 for legal/source resolution.

Implementation: `DVAActOnly/HarassmentSourceUnits.lean`, active-core exact-image projections and executable Main inventory. Exact-head full CI pending.


## Superseding U-265/U-306 verification — 2 January 2027

The earlier pending-CI checkbox above is historical and superseded. U-265 source-unit mapping passed documentation-synchronised full CI [53273554055](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273554055). The 21-unit U-306 semantic tranche, including current full-model integration, passed documentation-synchronised exact-head full CI [53304206928](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304206928). U-078 remains open; no paragraph (a) belief-clause construction is selected.
