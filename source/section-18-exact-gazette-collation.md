> **Binding source-boundary correction — 30 December 2026:** The amendment operation is established by the enacted Act text. Proclamation-dependent effective intervals remain unresolved because commencement proclamations are excluded by the project mandate. Do not use proclamation-derived dates as commencement proof.

> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

# DVA section 18 exact Gazette collation

**Status:** bounded amendment-operation collation completed; A1 remains open.

## Sources and effective versions

- Principal Act: Domestic Violence Act 116 of 1998, section 18.
- Earlier amendment: Independent Police Investigative Directorate Act 1 of 2011, Schedule 1, amendment item 1, Government Gazette 34298, 16 May 2011, printed pp. 34 and 36; effective 1 April 2012 under Proclamation R.3, Government Gazette 35018.
- Later amendment: Domestic Violence Amendment Act 14 of 2021, section 23, Government Gazette 45824, 28 January 2022, printed folios 56–58; effective interval unresolved under Act 14/2021 s 28(1).
- Section 23(a) amends subsections (1) and (2), and section 23(b) substitutes paragraph (a) of subsection (4). It does not replace section 18 in full.

## Act 14 of 2021 section 23 — exact operations

### Subsection (1)

The replacement begins:

> (1) No prosecutor [shall] may—

Paragraphs (a) and (b) remain the refusal-to-prosecute and withdrawal-of-charge acts. The qualifying scope is expanded from a contravention of section 17(1)(a) alone to that contravention **or any offence against a person in a domestic relationship** involving either:
- the infliction of grievous bodily harm or a dangerous wound against the complainant or a related person; or
- a threat with a weapon against the complainant or a related person.

The authorisation requirement remains: a Director of Public Prosecutions, or a senior prosecuting-authority member designated in writing by that Director, must authorise refusal or withdrawal, generally or in the specific case. The amendment also changes the former gendered phrase “[he or she has been] authorised” to “authorised thereto”.

### Subsection (2)

The National Director of Public Prosecutions must determine prosecution policy and issue policy directives for any offence arising from an incident of domestic violence, in consultation with the Minister and after consultation with the Directors of Public Prosecutions. The amendment removes “of Justice” from “Minister [of Justice]”. The current text's “must” is retained.

### Subsection (4)(a)

The replacement updates the reporting recipient and statutory reference:
- “Independent Complaints Directorate” becomes “Secretariat”;
- “that Act” becomes “section 4(1) of the Civilian Secretariat for Police Service Act, 2011 (Act No. 2 of 2011)”;
- “forthwith” becomes “immediately”.

The operative duty remains that a failure by a SAPS member to comply with an obligation under the Act or the national instructions must be treated as misconduct, and the Secretariat must be informed immediately of any such failure reported to SAPS.

## Earlier Act 1 of 2011 operations and retained boundaries

Act 1 of 2011 Schedule 1 item 1 had already:
- substituted subsection (4), including the Secretariat terminology and disciplinary-proceedings rule in paragraph (b); and
- substituted subsection (5)(c) and (d), replacing the former Independent Complaints Directorate references with the Secretariat.

Those operations took effect on 1 April 2012. The 2021 amendment changes subsection (4)(a) again, but does not re-enact subsection (4)(b) or subsection (5).

Subsection (3), subsection (4)(b), and subsection (5) are therefore outside the 2021 section 23 amendment. Their earlier statutory histories remain relevant to A1's retained-text reconciliation.

**Specific text-layer point:** Act 1 of 2011 Schedule 1 item 1(b) prints the substituted subsection 18(5)(d) with subparagraph (iii) only: “steps taken as a result of recommendations made by the [Independent Complaints Directorate] Secretariat.” The current working transcription likewise contains only subparagraph (iii). A later Acts Online display presents subparagraphs (i)–(iii), but that display does not override the enacted 2011 replacement text. The difference is recorded as a publication/display variance, not silently imported into the working text.

## Working-text reconciliation

The current working transcription was checked for:
- the expanded subsection (1) offence scope and weapon/serious-injury alternatives;
- the “shall” to “may” change and retained DPP authorisation;
- removal of “of Justice” in subsection (2);
- the Secretariat's correct statutory basis in subsection (4)(a);
- “immediately” replacing “forthwith”; and
- the distinct historical status of subsection (4)(b) and subsection (5).

The amended wording matches the enacted operations. No transcription correction was required in the bounded section 18(1), (2) and (4)(a) units.

## Page-image evidence and limits

The official Gazette text locators are Act 14/2021 printed folios 56–58 and Act 1/2011 printed folios 34–36. The official English Gazette page images at printed pp. 34 and 36 were freshly inspected on 23 December 2026. They were compared with the text-layer rendering and the current working transcription. Printed p. 38 is the next Schedule row, not part of the DVA amendment. The wider retained-text history of subsections not changed by Act 14/2021 is not closed by this collation.

## Authorities

- Domestic Violence Amendment Act 14 of 2021, s 23, GG 45824, printed pp. 56–58: https://www.justice.gov.za/legislation/acts/2021-014.pdf#page=29
- Independent Police Investigative Directorate Act 1 of 2011, Schedule 1 item 1, GG 34298, printed pp. 34 and 36: https://www.gov.za/sites/default/files/gcis_document/201409/a12011.pdf#page=18 (printed p. 34) and #page=19 (printed p. 36)
- Act 14/2021 s 28(1) makes commencement proclamation-dependent; the excluded proclamation is not used to establish an effective date.
- Proclamation R.3, GG 35018, 10 February 2012: https://www.gov.za/documents/independent-police-investigative-directorate-act-1-2011-16-may-2011


## Section 18(1) weapon-threat aggravator — section 1 definition link

The section 18(1) weapon-threat branch now requires typed evidence under the section 1 definition. `WeaponDefinitionEvidence` / `IsDvaWeapon` distinguish the six Firearms Control Act section 1 categories (external qualification input) from the residual-object category (DVA likelihood condition). `Section18AggravatingFacts.WeaponThreatDefinitionLinked` requires the weapon-threat assertion to correspond to supplied evidence, and `WeaponThreatEvidenceQualified` requires that evidence to satisfy the correct definition route. The linked condition is activated only for the other-offence limb of s 18(1); the s 17(1)(a) branch remains independent. Exact-head CI passed in [run 51339565025](https://github.com/zharia/legal-za-domestic-violence-act) for the same source tree as code head `72c04995ab9bd6f21483a24272e5150078bdd0fb`.


## Section 18(1) related-person target — section 1 definition-use reconciliation

The amended s 18(1) aggravating alternatives refer to grievous bodily harm, a dangerous wound or a weapon threat against the complainant or a related person. The term “related person” is the defined s 1(1) term, not an unrestricted ordinary-language description. The model therefore records complainant-targeted facts separately from related-person target evidence.

`Section18AggravatingFacts` carries typed `RelatedPersonDefinitionEvidence` for each related-person aggravator. `Section18ProtectedProsecution` records the complainant identity, and `RelatedPersonTargetsQualified` requires every supplied target record to refer to that same complainant and satisfy `IsRelatedPersonByStatutoryDefinition`. This preserves the definition's three alternatives: family membership, household membership, or a valid court-assessed close relationship. No shared-residence requirement is imported into the related-person definition. The complainant-only branches remain independent; the existing typed weapon evidence requirement remains applicable to either weapon-threat target route.

Regression coverage accepts a family-member target, rejects a target satisfying none of the statutory alternatives, and rejects a target whose relationship evidence is relative to another complainant. The independent s 17(1)(a) offence class and the complainant-only weapon-threat route remain separately tested.

**Source/version:** Act 14 of 2021 s 2 and s 23(a), GG 45824, 28 January 2022; relevant provisions have effective intervals unresolved under Act 14/2021 s 28(1). This is a consumer-link increment, not a new transcription or page-image pass.


## Source-hierarchy qualification — trailing authorisation proviso (25 December 2026)

The enacted s 18(1)(b)(ii) text places “unless authorised thereto, whether in general or in any specific case…” at the end of the weapon-threat subparagraph. The B1 hierarchy records this as a trailing qualifier within (ii), not as a sibling of the shared offence-scope clause. The source placement alone does not resolve whether the proviso also qualifies the earlier s 17(1)(a) alternative and the grievous-harm/dangerous-wound branch. The current `Section18DecisionPermitted` model applies authorisation to all `Section18ProtectedProsecution.Qualifies` cases. That is a broader reading and remains an explicit legal interpretation assumption under U-096. Do not silently treat the model as a definitive statement of the proviso's scope.


## 25 December 2026 — proof extraction for the section 1 weapon link

`DomesticViolence/Prosecution.lean` now proves both directions of the typed-evidence contract: `section18_weapon_threat_requires_dva_weapon` extracts a `WeaponDefinitionEvidence` record satisfying `IsDvaWeapon` whenever a complainant or related person is threatened with a weapon and the link/qualification predicates hold; `section18_no_weapon_threat_no_dva_weapon_evidence` proves that no typed weapon record can be attached when neither target was threatened. The underlying structure remains activated only in the s 18(1)(b) other-offence limb; s 17(1)(a) remains independent. Initial exact-head run [51812517268](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51812517268) failed in `Prosecution.lean` because the proof used the pre-case-split equality instead of reflexivity after dependent elimination; the formalisation build itself completed, but the executable inventory exposed the module error. Corrected the branch to use `rfl` in commit `19542e43d4d850dee8db5c26b50de66e604c3c23`. Replacement exact-head full CI [51812779913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51812779913) is queued. No legal scope beyond the existing source link is inferred.


The first correction run [51812779913](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51812779913) still failed in the same theorem: the existential equality after the option case split must use `rfl`, while the dependent qualification predicate must receive the original case equation `hEvidence`. Corrected that distinction in commit `2d5009819e66618f71ee7932f74bc9a210fa2633`. Exact-head full CI [51813216723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51813216723) passed at code head `2d5009819e66618f71ee7932f74bc9a210fa2633`, including the full Lean build and executable model inventory. The section 1 weapon-definition link to s 18(1)(b)(ii) is accepted.
