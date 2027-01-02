# Section 1 “harassment” — parent, nine paragraphs and eleven nested Roman units

**Issue:** U-265  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L361:harassment`  
**Top-level paragraph IDs:** `DVA:s-1:L363:a`, `DVA:s-1:L374:b`, `DVA:s-1:L381:c`, `DVA:s-1:L385:d`, `DVA:s-1:L387:e`, `DVA:s-1:L391:f`, `DVA:s-1:L394:g`, `DVA:s-1:L397:h`, `DVA:s-1:L407:i`  
**Nested IDs:** (a)(i) `L365`, (a)(ii) `L368`; (b)(i) `L377`, (b)(ii) `L379`; (h)(i) `L400`, (h)(ii) `L402`, (h)(iii) `L404`; (i)(i) `L410`, (i)(ii) `L412`, (i)(iii) `L414`, (i)(iv) `L416`  
**Implementation:** `DVAActOnly/HarassmentSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy

The parent has nine top-level paragraphs. Paragraph (a) has two Roman subparagraphs; paragraph (b) has two “whether or not” clarifiers; paragraph (h) has three disclosure-effect alternatives; paragraph (i) has four disclosure-effect alternatives. These eleven nested units remain children of their respective parents.

## Top-level mapping

The nine source paragraphs map to nine paragraph constructors. Paragraph (a) maps to two operational mechanisms (following/watching/stalking/pursuing/accosting and loitering near a relevant place); each of paragraphs (b)–(i) maps to one operational mechanism. The exact image is the existing ten-mechanism inventory.

## Nested mapping

- Paragraph (a)(i) and (ii) map to the two paragraph-(a) mechanisms.
- Paragraph (b)(i) and (ii) are preserved as non-requirement clarifiers: a conversation need not ensue and information need not be conveyed.
- Paragraph (h)(i)–(iii) map to abusive/degrading/offensive/humiliating effect; sexual integrity/dignity effect; and belief of harm/property damage.
- Paragraph (i)(i)–(iv) map to private-nature information; sexual integrity/dignity effect; abusive/degrading/offensive/humiliating effect; and belief of harm/property damage.

The five relevant-place classes and other internal model qualifiers are not inflated into additional source-unit nodes.

## Paragraph (a) belief-scope hold

The trailing belief-of-harm/property-damage clause remains represented by both existing readings: common scope across following and loitering, and nearest-antecedent scope applying to loitering only. U-265 does not resolve this statutory syntactic ambiguity. U-078 remains open for qualified legal/source determination.

## Formalisation and evidence

Added the nine top-level source units, paragraph mapping, exact nine-paragraph and ten-mechanism image proofs, nested source-unit inventories, mapping to existing mechanisms/effects, and explicit inventory for both paragraph-(a) belief-scope readings. The active core exposes the top-level exact-image theorems; Main prints all source inventories. No harassment qualification predicate was changed.

## Acceptance

- [x] Parent and nine top-level paragraph units mapped.
- [x] Paragraph (a)'s two mechanisms preserved.
- [x] Eleven nested Roman units preserved under their correct parents.
- [x] Paragraph (b) non-requirement clarifiers kept as clarifiers.
- [x] Paragraph (h)/(i) disclosure effects separately mapped.
- [x] Paragraph (a) belief-scope ambiguity remains open under U-078.
- [x] Exact-image proofs and active-core projections.
- [x] Exact-head full CI [53273466701](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273466701) passed at implementation head `619dbd442a64a2563c05437867eccf61f13ca931`, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53273554055](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53273554055) passed. U-265 accepted.
