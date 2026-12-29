# B1 primary-source reconciliation — long title, Preamble, enacting formula and Arrangement of Sections

**Review date:** 24 December 2026  
**Checklist anchors:** A1 source authority; B1 source-unit hierarchy and legal-effect disposition  
**DVA units:** long title; Preamble; enacting formula; Arrangement of Sections  
**Original primary instrument:** Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, Vol. 402, Notice 1551, printed folio 2  
**Arrangement amendment:** Domestic Violence Amendment Act 14 of 2021, GG 45824, 28 January 2022, s 1, printed folios 2 and 4  
**Commencement status under the binding source boundary:** unresolved. Act 14/2021 s 28(1) makes commencement proclamation-dependent; proclamations are excluded from this DVA formalisation's permitted substantive source corpus.  
**Status:** B1 primary-source locators and legal-effect classes reconciled for the long title, all 15 Preamble propositions, the formal enacting formula and the inserted Arrangement index. The Preamble's original text collation is reused from the prior page-image checked source record; no fresh page-image inspection is claimed. A1 global source reconciliation and B1/B2 closure remain open.

## 1. Source hierarchy and version boundaries

The original Act's long title, Preamble and enacting formula appear on printed folio 2 of GG 19537. The existing retained-text collation records direct page-image inspection and comparison with the working transcription; no textual discrepancy was identified. The official South African Government Gazette PDF was independently consulted for this reconciliation. The long title and Preamble remain original 1998 enactment text in the bounded five-amending-Act corpus. No operation in those five identified amending Acts targets the long title or Preamble.

The Arrangement of Sections is different. It was not part of the original 1998 Act. Section 1 of Act 14 of 2021 inserted it into the principal Act. The inserted table is printed across folios 2 and 4 of GG 45824. Act 14/2021 s 28(1) makes commencement dependent on a proclamation. Because proclamations are excluded by the binding DVA source mandate, the Arrangement's actual commencement date and effective interval are not established within the permitted corpus. Its publication on 28 January 2022 is not treated as its commencement date.

The Arrangement contains **34 listed entries**: 33 numbered section headings (including inserted lettered sections) and the Schedule. It does not list the Preamble. The repository's 35-component Whole-Act inventory separately includes the Preamble as a component; that 35 count must not be attributed to the Arrangement table itself.

## 2. B1 unit and legal-effect disposition

### 2.1 Long title

The long title states the Act's subject and broad object: provision for issuing protection orders concerning domestic violence and connected matters. It is an interpretive scope descriptor and Act-identification text. It does not itself supply an applicant, jurisdictional gateway, evidential threshold, remedy, order condition or enforcement power. Those must be drawn from operative provisions.

### 2.2 Preamble

The existing typed inventory in `DomesticViolence/Preamble.lean` preserves 15 propositions in four groups. Their source locators are snapshot line references in the comparison transcription; the controlling primary locator for each is the Preamble on GG 19537, printed folio 2.

| B1 source-unit group | Count | Legal-effect class | Bounded disposition |
|---|---:|---|---|
| `DVA:preamble:recognition:01–06:L39` | 6 | Legislative recognitions / interpretive premises | Recitals recognising the social evil, incidence, vulnerability, forms, range of domestic relationships and inadequacy of prior remedies. They are not evidential presumptions or independent causes of action. |
| `DVA:preamble:constitutional:01–02:L44` | 2 | Constitutional interpretive regard | References to equality and freedom/security of the person. They do not create a separate DVA cause of action or replace the constitutional text. |
| `DVA:preamble:international:01–04:L45–46` | 4 | International interpretive regard and named referents | State commitments concerning ending violence against women and children, and the two named UN Conventions (CEDAW and CRC). This records the Preamble's references; it does not decide treaty status, direct effect, incorporation or the content of external treaty obligations. |
| `DVA:preamble:purpose:01–03:L51` | 3 | Express statutory purposes | Maximum protection; measures to ensure relevant organs of State give full effect to the Act; and conveying State commitment to eliminating domestic violence. These are interpretive purposes, not free-standing operational duties, offences, deadlines or remedies. |

The second purpose is kept distinct from the first and third: the Preamble describes a State-implementation objective, but the enforceable duty of a particular organ, actor, or official must be grounded in the relevant operative section. The Preamble is not used to add an unstated condition to a statutory power or to displace the modality of an operative provision.

### 2.3 Enacting formula

The formula “BE IT THEREFORE ENACTED by the Parliament of the Republic of South Africa, as follows:—” records the formal enactment by Parliament. It is an enactment-formula source unit, not a substantive rule imposing an individual duty or creating an offence. No separate Lean predicate is warranted.

### 2.4 Arrangement of Sections

Act 14 of 2021 s 1 inserts an informational arrangement/index of the principal Act's components. Its 34 entries identify section numbers and titles; they are not additional operative statutory rules. The Arrangement is modelled as a navigation/source-structure unit only. The headings can support locating provisions but cannot substitute for the enacted operative text or prove the meaning of a heading.

## 3. Lean and ontology correspondence

- `DomesticViolence/Preamble.lean` already represents the six recognitions, two constitutional regards, four international regards and three purposes as distinct typed inventories. Existing count proofs and the purpose-distinctness proof are inventory checks, not proofs that the recitals independently create legal consequences.
- The long title and enacting formula have a reasoned non-mechanisable disposition as interpretive/identity metadata and formal enactment text, respectively.
- The Arrangement has a reasoned non-mechanisable disposition as an informational index. It must not be counted as 34 additional legal rules.
- The ontology's Preamble account is consistent with the above boundary: it is contextual/interpretive material, not an alternative source of operative predicates.

No Lean source or regression was changed in this source-only increment. Existing Preamble inventory code was inspected; it was not recompiled in this increment.

## 4. B1 locator and inventory correction

The B1 locator ledger now registers the 17 long-title/Preamble/enacting-formula source units and the separate Arrangement index unit. The ledger total increases from 644 to **662 rows**: the original 624 extracted rows plus 38 manually registered source units. The Preamble/front-matter component count becomes 18 (component heading plus 17 source units). The Arrangement is recorded separately and is not counted as one of the 35 Whole-Act components.

The earlier supplement described the Arrangement titles as identifying “35 components”. That wording was imprecise: the Arrangement itself lists 34 entries; the repository's 35-component inventory includes the Preamble separately. This note and the supplement correct that distinction.

## 5. Acceptance and remaining boundary

- [x] Reuse the existing primary-source page-image collation for long title, three Preamble recitals and enacting formula; no discrepancy was reported.
- [x] Confirm original Act source: GG 19537, 2 December 1998, printed folio 2.
- [x] Classify all 15 Preamble propositions without converting them into independent operative duties or remedies.
- [x] Confirm the Arrangement was inserted by Act 14/2021 s 1, GG 45824, printed folios 2 and 4.
- [x] Confirm that Act 14/2021 s 28(1) makes commencement proclamation-dependent; leave the actual Arrangement commencement date unresolved because the required proclamation is outside the permitted source corpus.
- [x] Correct the distinction between 34 Arrangement entries and the 35-component inventory that separately includes the Preamble.
- [ ] Complete A1's remaining principal-Act source-currency/discrepancy disposition.
- [ ] Complete B1 for all remaining section 1 definitions and operative source units.
- [ ] Complete B2 semantic assessment and independent South African legal review.

**This closes only the bounded front-matter B1 source/legal-effect tranche. It does not close A1, B1, B2 or the Act formalisation.**

## 6. Primary authorities and source records

- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed folio 2: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Parliament-hosted facsimile of the same original Gazette: https://www.parliament.gov.za/storage/app/media/Acts/1998/Act_116_of_1998_Domestic_Violence_Act.pdf
- Domestic Violence Amendment Act 14 of 2021, GG 45824, 28 January 2022, s 1, printed folios 2 and 4: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Existing page-image checked retained-text collation: `source/long-title-and-preamble-retained-text-collation.md`
- Existing original instrument folio index: `source/original-act-gazette-reconciliation.md`
- Existing structural inventory: `source/b1-preamble-and-schedule-source-units-2026-12-23.md`
