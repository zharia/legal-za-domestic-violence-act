# B1 primary-source reconciliation — section 1 “sexual harassment” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “sexual harassment”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 16  
**Commencement:** 14 April 2023 under Proclamation R.117/2023  
**Status:** enacted hierarchy and semantic mapping reconciled. The active Act-only implementation is `DVAActOnly/SexualHarassment.lean`; full exact-head core CI is pending. Historical `DomesticViolence/Definitions.lean` references are legacy and are not the active build path.

## 1. Source hierarchy

Act 14/2021 s 2 introduces the current definition as one unnumbered parent beneath s 1(1), with four top-level paragraph children:
- (a) unwelcome sexual attention where the respondent knows or ought reasonably to know it is unwelcome;
- (b) unwelcome explicit or implicit behaviour, suggestions, gestures, remarks, communications sent/delivered or electronic communications disclosed, directed to the complainant, with either of two subject-matter alternatives and the prescribed effect;
- (c) implied or expressed promise of reward if the complainant complies with a sexually oriented request; and
- (d) implied or expressed threat of reprisal, or actual reprisal, for refusal to comply with a sexually oriented request.

Paragraph (b) has two nested subparagraphs:
- (i) of a sexual nature; **or**
- (ii) regarding the complainant's or a related person's sexual orientation, gender or gender expression.

The two paragraph (b) subject-matter alternatives are disjunctive. The respondent-attribution and offending/intimidating/humiliating effect apply to the paragraph (b) route.

## 2. Formal representation

`DVASection1SexualHarassmentMechanism` selects one of the four statutory routes. `DVASection1SexualHarassmentFacts` carries route-specific evidence and explicit respondent/actor and complainant/target identity links:
- paragraph (a): sexual attention and respondent knowledge/constructive knowledge of its unwelcome nature;
- paragraph (b): unwelcome conduct, a typed conduct form, explicit/implicit mode, one of the two subject-matter alternatives and the offending/intimidating/humiliating effect;
- paragraph (c): promise of reward conditional on compliance with a sexually oriented request;
- paragraph (d): threat of reprisal or actual reprisal for refusal to comply with a sexually oriented request.

Where paragraph (b)(ii) relies on a related person's attributes, the model requires `RelatedPersonDefinitionEvidence` tied to the same complainant. The composition layer binds the respondent identity to the incident actor and the complainant identity to the incident target.

## 3. Regressions and boundaries

Positive and negative cases cover each of the four routes, the knowledge requirement in (a), the effect condition and content nature in (b), the related-person identity link, the conditional reward in (c), and the refusal/reprisal connection in (d). Composition regressions reject actor and target mismatches.

The Act-only model does not determine whether particular attention/conduct was unwelcome, whether the respondent knew or ought to have known, or whether the effect occurred; those remain evidence-backed facts. The implied/expressed promise and threat alternatives are typed separately, while actual reprisal remains its own route.

## 4. Acceptance

- [x] Validate one definition parent, four top-level paragraphs and two nested paragraph (b) children.
- [x] Preserve the four independent routes and paragraph (b)'s subject-matter OR.
- [x] Preserve explicit/implicit conduct and all listed communication modes.
- [x] Bind the related-person route to the statutory related-person definition.
- [x] Bind respondent to incident actor and complainant to incident target.
- [x] Add positive/negative route and identity regressions.
- [ ] Exact-head full Lean CI, including executable model inventory.
- [ ] Independent South African legal review.

**This closes one bounded B1 definition hierarchy/model increment only. It does not close A1, B1, A5 or the Act as a whole.**


## U-267 source-unit mapping — 2 January 2027

The parent `DVA:s1-def:L522:sexual-harassment` and four top-level paragraph units map to four distinct mechanisms. Paragraph (b) remains the parent of two nested subject-matter units: (i) sexual nature; and (ii) matters regarding the complainant or a related person's sexual orientation, gender or gender expression. The second nested unit maps to separate complainant and related-person content-nature tags, preserving the model's subject distinction.

The six conduct kinds, two expression modes, promise/threat modes and three content natures remain internal typed inventories, not extra paragraph source units. Existing actor/target, knowledge, effect, request, refusal and electronic-disclosure predicates are unchanged.

Implementation: `DVAActOnly/SexualHarassmentSourceUnits.lean`, active-core exact-image projections and executable Main inventory. Exact-head full CI pending.
