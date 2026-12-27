# Section 17 Act-only text model — 27 December 2026

## Scope correction

The former `DomesticViolence/Offences.lean` model uses dates such as 14 April 2023 and 3 April 2024 to select the operative text of DVA s 17 and the availability of subsections (2)–(4). Those dates are not stated as commencement dates for the relevant DVA amendments in the permitted Act texts:

- Act 14 of 2021 s 28(1) requires a presidential proclamation for its provisions other than the specific s 19A rule in s 28(2).
- Act 15 of 2023 s 35(2) states a proclamation commencement only for s 9. It does not state a commencement date for s 19, which substitutes DVA s 17(1)(d).

The actual proclamation dates and any default commencement rule are outside this project's source scope. The date-gated legacy module is therefore not imported into the Act-only core and its temporal predicates are not accepted as DVA propositions.

## Current Act-only representation

`DomesticViolence/ActOnlyOffences.lean` represents three textual versions of DVA s 17(1)(d), without assigning effective periods:

1. Original Act 116 of 1998 text — the s 8(4)(a) affidavit route, material falsity and wilfulness.
2. Act 14 of 2021 s 22 replacement text — the affidavit route, material falsity and wilfulness.
3. Act 15 of 2023 s 19 substituted paragraph — either the s 8(4)(a) affidavit or a declaration relating to an application contemplated in the DVA, together with material falsity and wilfulness.

The distinction is a text-version distinction only. No date is attached and no claim is made here about which version was operative on a particular day.

The s 17(3) provider/employee offence vocabulary is separated into `DomesticViolence/Section17ECSP.lean`. It records the four s 5B(11) failure routes, the two actor classes and the actor-specific s 17(3) penalty text: service provider fine ceiling R10,000; employee fine or imprisonment up to six months or both. It does not add a commencement date.

`DomesticViolence/ElectronicCommunications.lean` now imports the extracted s 17(3) vocabulary directly, rather than importing the legacy date-gated Offences module. `DomesticViolenceActCore.lean` imports the new date-free Act-only s 17 module.

## Verification status

The new text model and extracted vocabulary are in the Act-only executable dependency path. The first CI attempts after extraction built Lean modules but failed in `ElectronicCommunications.lean` because its former transitive `Offences` import had also supplied DVA definition, procedure and good-cause types. Direct imports for those DVA modules have been restored. Exact-head workflow for the import correction: [52158371463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158371463). It was running when this note was written; no success is claimed until it completes.

## Subsequent formalisation increment — 27 December 2026

Expanded DomesticViolence/ActOnlyOffences.lean to cover all four s 17(1) paragraph classes, original and amended penalty profiles, first/subsequent conviction bands, the s 17(2) s 5A(3) cross-reference and six-month penalty, and the s 17(4) s 2B(4) cross-reference and three-year penalty. Penalty maxima are stored in months to avoid mixing units. Positive/negative theorems retain the affidavit/declaration alternatives and the cumulative material-falsity/wilfulness elements. The s 17(3) actor-specific model remains date-free.

Exact-head CI passed for the section 17 semantic increments and their first core inventory: runs 52158740228, 52158760329, 52158815013 and 52158821826 passed for their respective code heads. Later import-isolation commits require their own exact-head run.

## Next

Complete the DVA-internal offence predicates referenced by s 17(2), s 17(3) and s 17(4), then bind each to the relevant s 17 offence and penalty interface. Formalise the complete s 17(1)(a)–(c) event and actor links, and add a direct clause-by-clause traceability table. Do not add external commencement dates or external legal material.


## Section 17 clause-to-model crosswalk — 27 December 2026

| DVA text anchor | Enacted text proposition retained | Act-only Lean anchor |
|---|---|---|
| s 17(1)(a) | Contravention of a prohibition, condition, obligation or order imposed under s 7 | DVASection17Subsection1Facts.section7ContraventionEstablished; DVASection17Subsection1OffenceCommitted |
| s 17(1)(b) | Contravention of s 11(2)(a): publication that may identify a party | identityRevealingPublicationOccurred and publicationMayIdentifyParty, conjunctively required |
| s 17(1)(c) | Failure to comply with a court direction under s 11(2)(b) | section11_2_bCourtDirectionIssued and failureToComplyWithSection11_2_bDirection, conjunctively required |
| Original s 17(1)(d) text | Wilfully false statement in a material respect in the affidavit referred to in s 8(4)(a); the original Gazette wording is preserved as a distinct text version | DVASection17ParagraphDAffidavitTextSatisfied / DVASection17ParagraphDTextSatisfied .originalAct116 |
| Act 14 of 2021 s 22 replacement s 17(1)(d) | Affidavit referred to in s 8(4)(a), wilfully false in a material respect | DVASection17ParagraphDTextSatisfied .act14Of2021Section22 |
| Act 15 of 2023 s 19 substitution | Affidavit alternative OR declaration relating to any application contemplated in the DVA; wilfulness and material falsity remain cumulative | DVASection17ParagraphDAct15TextSatisfied; DVASection17ParagraphDTextSatisfied .act15Of2023Section19 |
| Original s 17 penalty sentence | Paragraph (a): maximum five years; paragraphs (b)–(d): maximum two years; fine, imprisonment or both | DVASection17OriginalPenaltyFor |
| Act 14 s 22 replacement s 17(1)(i)–(ii) | First and subsequent conviction bands; (a) 5/10 years; (b)–(d) 2/4 years; statutory alternatives preserved | DVASection17AmendedPenaltyFor; DVASection17PenaltyForTextVersion |
| s 17(2) | Offence cross-reference to s 5A(3); maximum imprisonment six months, fine or both | DVASection17Subsection2OffenceCommitted; DVASection17Subsection2Penalty |
| s 17(3) | Four s 5B(11)(a)–(d) routes; provider/employee actor distinction and different penalty maxima | Section17ECSPFailure; Section17ECSPActor; DVASection17_3PenaltyForActor |
| s 17(4) | Offence cross-reference to s 2B(4); maximum imprisonment three years, fine or both | DVASection17Subsection4OffenceCommitted; DVASection17Subsection4Penalty |

The section 17(2) and s 17(4) offence references are now composed with Act-only models of the underlying DVA provisions: DVAActOnly.Section5AWitness models the subpoena-or-warning gateway and four s 5A(3) failure routes; DVAActOnly.Reporting models the residual adult route, the three epistemic alternatives, the permitted s 2B(1) recipient, the timing duty and the s 2B(4) failure offence. The cross-reference remains wholly within the DVA. Prescribed form/manner details and external professional definitions are not imported.

## Current module location and verification

The accepted isolated build library is DVAActOnly (root module DVAActOnly.lean; provision modules under DVAActOnly/). DomesticViolenceActCore imports DVAActOnly.Preamble, DVAActOnly.Offences, DVAActOnly.AmendmentChronology, DVAActOnly.Schedule and DVAActOnly.Coverage. The old DomesticViolence.WholeAct catalogue is not in this import closure. Exact-head workflow 52159418352 passed for core imports at commit 232fe9b4badb7e1c4fb9cd46b52eecfc8fdf4eec. The later paragraph predicate and version-inventory increments are under exact-head CI runs 52159530296, 52159553892 and 52159558992; their acceptance remains pending until those runs complete.


## DVA-internal offence composition — 27 December 2026

- s 17(2) now composes directly with DVAActOnly.Section5AWitness.DVASection5AWitnessOffence. The offence requires either a person subpoenaed under s 5A(1) or warned by the court under s 5A(2), plus at least one of the four enumerated s 5A(3) failures. The six-month/fine/both penalty remains in the s 17(2) penalty model.
- s 17(4) now composes directly with DVAActOnly.Reporting.DVASection2BFailureOffence. The offence requires the residual route (s 2A circumstances do not apply), an adult reporter (18+ under the DVA child-age boundary), a protected person within the DVA classes, one of the three express epistemic bases (knows, believes, reasonably suspects), and failure to comply with the s 2B(1) recipient/timing duty. The three-year/fine/both penalty remains in s 17(4).
- s 2B(2) prescribed form/manner and reasons are deliberately not included as elements of the s 2B(4) offence, which attaches to failure to comply with subsection (1). Their prescribed details are outside scope.
- Positive and negative regressions include the age-18 boundary, age-17 rejection, absent epistemic trigger, timely report to a permitted recipient, and the s 5A process/failure gateways.

Exact-head CI for the latest integrated changes is pending; no success is claimed until the active DVA-only build and executable inventory pass.
