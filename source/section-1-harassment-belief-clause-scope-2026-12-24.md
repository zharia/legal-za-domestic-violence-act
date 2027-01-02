# Section 1 harassment paragraph (a) — belief-clause scope formalisation

**Date:** 24 December 2026  
**Checklist:** A1 (source interpretation), B1 (nested source-unit hierarchy), A5 (definition semantics)  
**Provision:** DVA s 1(1), definition of “harassment”, paragraph (a)(i)–(ii)  
**Amending instrument:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed pp. 10–12  
**Effective interval:** UNRESOLVED under the permitted Act-only source corpus; Act 14/2021 s 28(1) makes commencement proclamation-dependent, and proclamation material is excluded.  
**Status:** competing syntactic readings are now represented explicitly in Lean; independent legal interpretation remains required.

## 1. Source and source-unit boundary

The enacted paragraph is structured as:

- paragraph (a): “the unreasonable—”
  - (i): following, watching, stalking, pursuing or accosting of the complainant or a related person; or
  - (ii): loitering outside or near a listed place where the complainant or a related person resides, works, carries on business, studies or happens to be,
- followed by the relative clause: “which inspires the belief in the complainant that they or a related person may be harmed or their property may be damaged”.

The Gazette places the relative clause immediately after subparagraph (ii), following the comma after the place description. The corresponding provisional B1 IDs are:

- `DVA:s-1:L363:a` — paragraph (a), “the unreasonable—”;
- `DVA:s-1:L365:i` — subparagraph (i), following/watching/stalking/pursuing/accosting;
- `DVA:s-1:L368:ii` — subparagraph (ii), loitering.

The trailing “which inspires” text is an unnumbered continuation of paragraph (a), not a separate labelled source unit. The B1 IDs remain snapshot-derived candidates pending the wider canonical source-unit reconciliation.

Primary text: [Act 14 of 2021, s 2, official Gazette PDF](https://www.justice.gov.za/legislation/acts/2021-014.pdf), printed pp. 10–12. The text layer places subparagraphs (i) and (ii) at printed p. 10 and the continuation clause at printed p. 12. National Instruction 7/1999 and later amendments are delegated instruments and are excluded from the project source corpus; they are not used to establish this wording or its effective interval.

## 2. Interpretive question

Two readings are grammatically available:

1. **Common-scope reading:** the relative clause qualifies the combined “unreasonable” alternatives in paragraph (a), so both following and loitering require the belief-of-harm/property-damage condition.
2. **Nearest-antecedent reading:** the relative clause qualifies the immediately preceding loitering alternative in subparagraph (ii); following in subparagraph (i) requires unreasonableness but not that additional belief condition.

The Gazette's placement supports the second reading by proximity, while the paragraph-level structure can support the first. No judicial decision or authoritative interpretation resolving this precise scope question has been identified in this increment. The repository must not disguise the choice as settled law.

## 3. Lean formalisation

The active current-law implementation is `DVAActOnly/Harassment.lean` (the legacy `DomesticViolence/Definitions.lean` is not current-law acceptance evidence). It defines:

- `HarassmentParagraphABeliefScope.bothFollowingAndLoitering`;
- `HarassmentParagraphABeliefScope.loiteringOnly`;
- `HarassmentQualifiesUnder`, parameterised by that interpretation; and
- `HarassmentQualifies`, retained as the existing default alias for the common-scope reading pending legal review.

The loitering branch requires both unreasonableness and the belief condition under either interpretation. The following branch requires unreasonableness in both readings and requires the belief condition only under the common-scope reading.

`DomesticViolence/Verification.lean` adds regressions proving:
- unreasonable following without the belief condition qualifies under the narrower reading;
- the same facts do not qualify under the common-scope reading; and
- loitering without the belief condition does not qualify under the retained default.

This makes the disputed semantic choice inspectable and testable without silently selecting the narrower reading. It does not assert that the narrower reading is legally correct.

## 4. Verification and limits

Code commits:
- Definitions: `c482b4173c37a259620d98381151dc3c438f9301`
- Verification: `188887680756421441824ad640c20314404e27b5`

Exact-head CI for the verification commit must pass before this increment is marked verified. The source text and source-unit IDs are recorded; this does not complete the 589-unit B1 reconciliation, all 52 definition-use links, A1, or independent South African legal review. The proclamation-derived 14 April 2023 date is not accepted as an Act-only effective-date finding.

## 5. Required disposition

Obtain independent South African legal interpretation of whether the final “which inspires” clause in s 1(1)(a) qualifies both subparagraphs or only subparagraph (ii). Until then, preserve both interpretations and keep the current common-scope default explicit. Do not alter the enacted transcription.


## Verification correction log

The first exact-head run, [51615656314](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615656314), failed in `DomesticViolence.Verification`: existing examples unfolded the public alias but not the new parameterised predicate. The model compiled; the regression proofs did not reduce through the new definition. The repair explicitly unfolds `HarassmentQualifiesUnder` at 28 existing proof sites. Repair commit: `255c40e0809781a41fe6b27958f6c0f04e711e27`. Exact-head full CI [51615886231](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51615886231) passed against code head `255c40e0809781a41fe6b27958f6c0f04e711e27`, including pinned Lean build, proof-hole scan and executable model inventory.


## Source-unit register update

The four corresponding B1 rows (harassment definition parent, paragraph (a), subparagraphs (i) and (ii)) were updated with their Gazette hierarchy, effective interval and U-078 qualification in commit `ce07f060e26f66ae7b87f9b475cbb9f4c9c8ffdb`. The section 1 definition-use disposition was updated in commit `e6dc1ed297b7b5f41a9eaf4e4c72f1ba3684b45d`. This closes only the four-row hierarchy/source-anchor tranche; the rest of B1 remains open.


## Act-only commencement correction — 2 January 2027

The earlier header's date of 14 April 2023 was derived from Proclamation R.117, which is outside the binding project corpus. It is superseded. The permitted Act text makes commencement proclamation-dependent but does not itself supply the proclamation date. The effective interval is therefore **unresolved** in this project; no date is asserted. The delegated National Instruction is likewise excluded and is not used as corroboration or an acceptance source.

The active DVA-only model remains `DVAActOnly/Harassment.lean`. Its two belief-scope readings, the common-scope compatibility default and the paragraph-A scope inventory remain explicit. U-078 remains open pending qualified legal interpretation.


## U-370 — active-core scope inventory — 2 January 2027

The active core now proves the exact two-entry, duplicate-free belief-scope inventory and that the public qualification alias retains the common-scope reading. Main reports both readings and labels U-078 unresolved. Exact-head full CI [53339522281](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53339522281) passed all gates. The Act 14/2021 s 2 effective interval remains unresolved under the permitted source corpus; the former proclamation-derived 14 April 2023 date is superseded. U-078 remains open.
