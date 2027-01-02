# DVA section 1 harassment — Act-only formalisation — 27 December 2026

## Scope and primary source

This increment formalises only the DVA definition of "harassment" in section 1(1), as substituted by the Domestic Violence Amendment Act 14 of 2021, section 2. The relevant enacted text is in GG 45824, printed pages 10–12. The original definition and amendment delta are collated in `source/section-1-harassment-intimidation-physical-abuse-exact-collation.md`; the nested source hierarchy is recorded under canonical parent `DVA:s1-def:L361:harassment`.

No regulation, National Instruction, directive, external statute or case-law proposition is imported. DVA terms which expressly depend on another enactment remain opaque qualification inputs.

## Statutory structure

The definition has nine top-level paragraphs and ten operative mechanisms because paragraph (a) has two alternatives:

- (a)(i) unreasonable following, watching, stalking, pursuing or accosting of the complainant or a related person;
- (a)(ii) unreasonable loitering outside or near a listed place where the complainant or a related person resides, works, carries on business, studies or happens to be;
- (b) repeated contact with the complainant by means of a DVA electronic communications service;
- (c) repeated sending/delivery of packages, communications or other objects, or leaving them where they may be found, given or brought to the complainant's attention;
- (d) unauthorised access to the complainant's communication or electronic communication;
- (e) monitoring or tracking of the complainant's movements, activities or interpersonal associations without consent;
- (f) unauthorised entry into an exclusive part of a joint residence or other property of the complainant;
- (g) unreasonable interference with property exclusively used by or in the possession of the complainant;
- (h) specified electronic disclosure to, or communication received by, the complainant, with one of three statutory effects;
- (i) specified electronic disclosure or communication availability to another person concerning the complainant, with one of four statutory effects.

## Material semantic controls

1. Related-person targeting is available only in paragraph (a), and the related-person evidence is bound to the same complainant and target identities.
2. Paragraph (b)'s "whether or not" clauses are not turned into requirements: a conversation need not ensue and information need not be conveyed.
3. Paragraph (c) keeps repeated sending/delivery distinct from leaving objects for discovery. Where the object is a communication, it must satisfy the DVA's own communication definition.
4. The DVA's defined "communication" is represented as information/ideas imparted through a non-electronic medium. Its listed illustrations are letter, text, photo, video recording and audio recording; it expressly excludes electronic communication. Electronic communication is a disjoint class whose external statutory qualification remains opaque.
5. Paragraph (d) accepts either the DVA-defined communication or electronic communication, but the evidence event must match the actual access category and the same item identity.
6. Paragraph (e) requires monitoring/tracking and absence of complainant consent.
7. Paragraph (f) preserves its two entry alternatives and requires absence of permission.
8. Paragraph (g) requires unreasonable interference with property exclusively used by or in the possession of the complainant. **It does not include a vested-interest alternative.** An earlier B1 draft incorrectly imported that phrase from the separate DVA definition of damage to property; the assertion has been withdrawn and the source note corrected.
9. Paragraph (h) requires one of three effects: abusive/degrading/offensive/humiliating; violation/offence of sexual integrity or dignity; or inspiration of belief of harm/property damage.
10. Paragraph (i) requires one of four effects: private information; violation/offence of sexual integrity or dignity; abusive/degrading/offensive/humiliating; or inspiration of belief of harm/property damage.

## Paragraph (a) interpretive boundary

The trailing "which inspires the belief" relative clause admits two syntactic readings already recorded in U-078: it may qualify both paragraph (a) alternatives, or only the immediately preceding loitering alternative. The Lean model exposes both interpretations through `DVASection1HarassmentParagraphABeliefScope`. The common-scope reading remains the default; the narrower reading is available for comparison. No interpretation is presented as independently settled.

## Code and tests

Added `DVAActOnly/Harassment.lean`, importing only the Act-only relationship definition. It defines the nine paragraphs, ten mechanisms, five place classes, the DVA communication/electronic-communication distinction, typed communication events, same-item identity links, target attribution, and the paragraph (a) scope parameter.

Regressions include:
- paragraph (b) qualifies where neither conversation nor information transfer occurs;
- repeated electronic-service contact fails without repetition;
- paragraph (a) unreasonable conduct and the belief-scope alternatives;
- paragraph (e) consent boundary;
- paragraph (f) permission boundary;
- paragraph (g) property nexus and reasonableness;
- paragraph (d) same-item identity and rejection of communication/electronic-communication category substitution;
- paragraph (h) and (i) positive disclosure effects and identity mismatch.

The module is imported into `DomesticViolenceActCore`; core inventory theorems expose nine paragraphs and ten mechanisms. `Main.lean` reports paragraph, mechanism and relevant-place counts.

## Verification state

The standalone harassment module passed exact-head workflow 52168338726 at commit `03c424082a3ac84ca2fa1423094cfedf04a76648`. Core integration and executable inventory are in workflows 52168358415 and 52168373412. These must pass at the final code head before the harassment increment is accepted. Source corrections and documentation updates are recorded separately; no acceptance is claimed solely from the module build.


## Superseding current-Act semantic acceptance — 2 January 2027

The earlier verification-state paragraph records the initial module integration and is superseded for the current Act-only model by U-265 source-unit acceptance and U-306's 21-unit semantic tranche. Documentation-synchronised exact-head full CI [53304206928](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53304206928) passed, including full Lean build and executable model inventory. U-078 remains an explicit legal interpretation hold; no effective date is asserted from excluded proclamation material.
