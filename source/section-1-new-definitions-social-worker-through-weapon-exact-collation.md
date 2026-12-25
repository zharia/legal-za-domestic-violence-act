# Section 1 exact Gazette collation — social worker through weapon

**Review date:** 22 December 2026  
**Provision:** DVA s 1(1), four definitions inserted by Act 14 of 2021, s 2  
**Effective interval:** 14 April 2023 onward, subject to later amendment in the version register.  
**Status:** Enacted Gazette text compared with the current repository transcription; no discrepancy found.

## Scope and source method

This tranche covers “social worker”, “spiritual abuse”, “third party actor” and “weapon”. The controlling instrument is Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, 28 January 2022, printed pp. 16 and 18.

The official Justice-hosted Gazette text layer was checked for the complete wording and paragraph structure. The existing page-image coverage register records the complete Act 14 s 2 printed-page sequence (pp. 4–18) as visually inspected. This collation relies on that existing register; no fresh visual inspection of printed pp. 16 or 18 is claimed.

The current wording was read from `source/domestic-violence-act-116-of-1998.md`, s 1(1). Line wrapping is disregarded only; wording, punctuation, paragraph structure, statutory references and conjunctions are retained.

Primary source: https://www.justice.gov.za/legislation/acts/2021-014.pdf, s 2, printed pp. 16 and 18. Commencement: Proclamation R.117 of 2023, GG 48419, 14 April 2023: https://www.gov.za/sites/default/files/gcis_document/202304/48419rg11571proc117.pdf.

## Exact enacted wording and transcription comparison

### 1. “social worker”

**Gazette wording:**

> “social worker” means a person registered as a social worker in terms of section 17 of the Social Service Professions Act, 1978 (Act No. 110 of 1978);

**Current transcription:** Identical wording, punctuation and statutory citation.

**Disposition:** Match. The registration requirement and s 17 cross-reference are preserved. No correction.

### 2. “spiritual abuse”

**Gazette wording:**

> “spiritual abuse” means—
>
> (a) advocating hatred against the complainant because of their religious or spiritual beliefs, that constitutes incitement to cause harm to the complainant;
>
> (b) preventing the complainant from exercising their constitutional right to freedom of conscience, religion, thought, belief and opinion, including to give external manifestation to their religious or spiritual convictions and beliefs; or
>
> (c) manipulating the complainant’s religious or spiritual convictions and beliefs to justify or rationalise abusing the complainant;

**Current transcription:** Identical wording, punctuation, paragraph order and conjunctions.

**Disposition:** Match. The three distinct routes and the concluding “or” before paragraph (c) are preserved. No correction.

### 3. “third party actor”

**Gazette wording:**

> “third party actor” means any person—
>
> (a) who is not or has not been in a domestic relationship with a complainant;
>
> (b) who conspired with, was procured by, or used by, the respondent to commit an act of domestic violence against the complainant; and
>
> (c) who—
>
> (i) committed or allegedly committed an act of domestic violence against the complainant; or
>
> (ii) aided or allegedly aided the respondent in the commission of an act of domestic violence against the complainant;

**Current transcription:** Identical wording, punctuation, paragraph hierarchy and conjunctions.

**Disposition:** Match. The outsider condition, respondent-link condition and commission/aiding alternatives are preserved. No correction.

### 4. “weapon”

**Gazette wording:**

> “weapon” means—
>
> (a) any airgun, ammunition, imitation firearm, muzzle loading firearm, firearm or handgun as defined in section 1 of the Firearms Control Act, 2000 (Act No. 60 of 2000); or
>
> (b) any object, other than that which is referred to in paragraph (a), which is likely to inflict grievous bodily harm or a dangerous wound, if it were used to commit an assault.

**Current transcription:** Identical wording, punctuation, statutory citation and paragraph structure.

**Disposition:** Match. The incorporated Firearms Control Act categories and residual grievous-bodily-harm/dangerous-wound limb are preserved. No correction.

## Collation result

All four definitions match the enacted Act 14 of 2021 s 2 wording in the current repository transcription. No transcription change was required.

Dedicated new-definition exact-text collation records now cover **31 of the 31 new defined-term identities**. This completes the dedicated definition-record coverage for the new identities. The 24 original definition identities remain separately collated at 24/24. This does not close the full current s 1(1) token-level check, s 1(2) comparison, Act-wide retained-text redline, discrepancy disposition or independent South African legal review. No Lean source, ontology, executable code or tests were changed.


## Section 18(1) operative use of the “weapon” definition

The s 18(1) threat-with-a-weapon aggravator is now linked to the s 1 definition through `WeaponDefinitionEvidence` / `IsDvaWeapon` in `Definitions.lean` and `Section18AggravatingFacts` in `Prosecution.lean`. The model separates the six Firearms Control Act s 1 categories from the residual-object likelihood limb. It does not model the Firearms Control Act itself; the six-category classification is an external evidence input. The residual object must be likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault. The boolean threat fact and optional typed evidence must correspond. Exact-head CI passed in [run 51339565025](https://github.com/zharia/legal-za-domestic-violence-act).


## B1 source-hierarchy disposition — “social worker” (25 December 2026)

The definition is one unnumbered parent at current working-text line 548, with no enacted paragraph or subparagraph children. Its operative qualification is registration as a social worker in terms of section 17 of the Social Service Professions Act, 1978 (Act 110 of 1978). That incorporated registration reference is part of the parent definition; it is not a separate DVA paragraph or a DVA-issued designation route.

The exact Gazette-to-transcription comparison above confirms the wording and citation. The DVA definition does not itself reproduce the full Social Service Professions Act registration regime. Registration status remains an external qualification/evidence input, and no current registration fact is inferred from a person's title or employment.

**B1 validated:** one unnumbered definition parent, no child units; incorporated s 17 registration requirement retained. Act 14/2021 s 2, GG 45824 printed p. 16; commencement 14 April 2023. Existing A5 social-worker/functionary consumer link is documented in `source/section-1-social-worker-functionary-consumer-link.md`. No Lean code changed in this source-hierarchy increment.


## B1 source-hierarchy disposition — “third party actor” (25 December 2026)

The definition is one unnumbered parent at current working-text line 563. Paragraphs (a), (b) and (c) are cumulative requirements: (a) the actor is not or has not been in a domestic relationship with the complainant; (b) the actor conspired with, was procured by, or was used by the respondent to commit an act of domestic violence against the complainant; and (c) the actor satisfies one of two alternative conduct routes. Paragraph (c) is itself the parent of subparagraphs (i) and (ii): commission/alleged commission, or aiding/alleged aiding. The two subparagraphs are alternatives, not cumulative requirements.

The source hierarchy is therefore parent → three cumulative paragraph-level conditions (a), (b), (c) → two sibling alternatives (c)(i)/(ii). Do not flatten (c)(i)/(ii) into top-level siblings of (a)/(b), and do not treat conspiracy/procurement/use as alternatives to the outsider or actor-conduct requirements. The third-party actor's outsider status is relative to the complainant; its respondent connection is separately expressed in paragraph (b). The distinct respondent attribution route remains governed by s 1(2)(c).

**B1 validated:** one unnumbered parent, three cumulative labelled children, with paragraph (c) containing two alternative subparagraphs. Exact Gazette text and current transcription match as recorded above; Act 14/2021 s 2, GG 45824 printed p. 18; commencement 14 April 2023. No Lean code changed in this source-hierarchy increment.


## B1 source-hierarchy disposition — “weapon” (25 December 2026)

The definition is one unnumbered parent at current working-text line 580 with two sibling paragraph alternatives. Paragraph (a) covers six incorporated firearm-related classes under s 1 of the Firearms Control Act 2000: airgun, ammunition, imitation firearm, muzzle loading firearm, firearm and handgun. Paragraph (b) is the residual-object route: an object other than one referred to in paragraph (a), which is likely to inflict grievous bodily harm or a dangerous wound if used to commit an assault. The two paragraphs are alternatives; paragraph (b) expressly excludes objects already within paragraph (a).

The six categories in paragraph (a) are an internal list of incorporated classes, not six independently numbered DVA subparagraphs. The Firearms Control Act classification remains an external evidence input. Paragraph (b)'s likelihood condition is conditional on use to commit an assault; it is not a general dangerousness test detached from that statutory hypothetical. The two harm outcomes (grievous bodily harm or a dangerous wound) remain alternatives.

**B1 validated:** one unnumbered parent, two sibling paragraph alternatives (a)/(b), with six incorporated classes within (a) and a residual-object/assault-likelihood condition in (b). Existing typed evidence and s 18 consumer link are recorded in `DomesticViolence/Definitions.lean` and the section 18 source collation. No Lean code changed in this B1 increment.
