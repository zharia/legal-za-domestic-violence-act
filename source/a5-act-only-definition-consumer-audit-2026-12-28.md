# Section 1 A5 definition-to-operative-use audit — Act-only pass — 28 December 2026

## Scope and method

This is the active scope-corrected A5 work record. The only permitted sources are Act 116 of 1998 and provisions of amending Acts insofar as they amend Act 116. Each candidate consumer must be a provision in that corpus. An external statute named by the DVA remains an opaque qualification; its text and legal tests are not imported. Regulations, forms, directives, National Instructions, tariffs, Legal Aid material and other instruments are excluded, even where a DVA provision refers to them.

The former `source/section-1-definitions-coverage-matrix.md` is retained as a historical candidate index. Its old consumer annotations are not proof of current A5 closure. Its Minister and “this Act” rows have been corrected for the present scope, and its warning now excludes every legacy mixed-scope annotation from progress counts.

The audit tests, for each definition:
1. the exact DVA provision(s) which use the defined term;
2. whether the use is operative, a literal cross-reference/title, or only a candidate text hit;
3. whether the Act-only predicate consumes the section 1 definition itself;
4. whether identity continuity is required by the DVA text and, if so, is represented; and
5. whether any external reference remains opaque without importing its content.

## Definition inventory

The consolidated section 1 inventory contains these 52 candidate terms. Listing a term here is a denominator record, not a claim that its consumers have been audited or that the term has a live operative use.

| # | Section 1 term | A5 status after this pass |
|---:|---|---|
| 1 | capture | **Consumer bridge accepted:** same document identity, same DVA-defined clerk and same qualified repository are linked across 17 named capture-consumer kinds in ss 4, 4A, 5 and 6. Directive manner/format and prescribed “other information” remain opaque; no instrument content imported. Exact-head full CI [52216171269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52216171269) passed.
| 2 | care giver | **Known DVA consumer paths closed:** section 1 functionary route, s 2A(2) reporter identity and s 4(3)(a) functionary applicant identity. Daily-needs responsibility OR substantial contact remains a disjunction; recipient class and same-recipient identity preserved. Exact-head full CI [52217169903](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52217169903) passed.
| 3 | child | `DVASection1Child` is the DVA under-18 predicate. Consumer links now include s 1 complainant child-in-care; parent/parental-responsibility relationship route; s 2A/s 2B reporting; s 4(3)(b)(i), s 4(4); s 5(1A)(a)–(b); s 7(4), s 7(5)(c) and s 7(6). The s 7(4) maintenance beneficiary class `.child` is explicitly projected to matching DVA child evidence and the under-18 threshold by `dva_s1_emergency_maintenance_child_beneficiary_requires_under_18`; age 18 is rejected. The DVA's s 18B(2)(a), (b), (d) directive-content references and s 19(1)(c) Legal Aid reference are excluded under the binding mandate; no directive-topic or Legal Aid content is modelled. Exact-head full CI [52225648242](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52225648242) passed at code head `8147b92f70e75cf57fd56e28ead60650d8365ca7`. A5 remains partial pending complete source-first inventory and consumer verification; exclude all external child-law content. |
| 4 | clerk of court | `DVASection1ClerkOfCourtQualifies` retains the external appointment qualification as opaque and includes clerk/assistant-clerk roles. All identified operative in-scope consumers in ss 4, 4A, 5, 6, 7(4A)(e), 8, 9, 10 and 13 now have Act-only models or consumer bridges in `DVAActOnly/ClerkConsumers.lean`, `ClerkConsumersSections5And6.lean`, `ClerkConsumersSections7To13.lean` and `CaptureConsumers.lean`. Complete source-first text-hit inventory: `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md`. s 18A directive content is excluded. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed at code head `5e3f8d04a9ee7a7f098676aa5dc2092840138ea3`. Consumer-link inventory complete for current text; A5 remains Partial pending source/version/effective-interval reconciliation and independent review. |
| 5 | close relationship | `DVASection1CloseRelationshipAssessment` now records the five enacted criteria (with paragraph (b) as one combined dependence-and-commitment criterion), evidence separately, a non-empty considered-criteria selection and the court's evaluative conclusion. This is the provisional U-083 interpretation; no cumulative all-five gate and no positive evidence threshold is imposed. `DVASection1DomesticRelationshipEstablished` keeps shared/former-shared residence in s 1(1)(f) only; `DVASection1RelatedPersonEstablished` does not import that residence requirement. Source notes: `source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md`, `source/section-1-close-relationship-definition-audit.md`. Exact-head full CI [52227809782](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227809782) passed at code head `80da50a78da224a1a2af8b9eab8ee598f556ef81`. A5 remains Partial pending U-083 legal disposition, source/version/effective-interval reconciliation and independent review. |
| 6 | coercive behaviour | Typed form predicate exists; s 4/s 5 consumer composition requires DVA-only source review. |
| 7 | communication | The harassment model distinguishes ordinary DVA communication from electronic communication; the electronic branch consumes the typed electronic-communication predicate. Remaining DVA consumer inventory is open. |
| 8 | complainant | `DVASection1DirectComplainantQualifies` binds the same person across DVA domestic relationship and typed domestic-violence evidence; `DVASection1ComplainantEvidence.childInCare` includes an under-18 child in the care of a qualifying primary complainant without inventing separate child DV/relationship evidence. `DVASection1RespondentComplainantDefinitionLinkQualifies` composes respondent and complainant definitions, same primary person/respondent and same relationship evidence. Remaining operative consumer audit continues. CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645) passed.
| 9 | controlling behaviour | Typed form predicate exists; s 4/s 5 consumer composition requires DVA-only source review. |
| 10 | court | DVA-only consumer links exist for several provisions; complete current-text audit remains open. |
| 11 | damage to property | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 12 | disclose by means of an electronic communications service | Three typed alternatives and the send-versus-storage/link accessibility distinction are implemented. The typed electronic-communication record composes the disclosure predicate; harassment electronic-disclosure evidence consumes it with communication-identity continuity. The s 5B(1)(a) direction gateway consumes that same typed electronic-communication predicate; s 5B(1)(b)(i) now binds the origin-role identity-number record to the same communication identity and assigned-person label in `DVAActOnly/Section5BDirectedParticulars.lean`. This is a bounded consumer join, not proof of external provider records or event authenticity. Section 5B(6)(a)'s removal/disabling order still lacks a typed join to the same communication and the provider whose service hosted or disclosed it; this is explicitly open. See `source/section-1-electronic-disclosure-integration-audit-2026-12-28.md` and `source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md`. |
| 13 | Director-General | DVA definition model exists; s 18B/19A consumer identity links require source-first review. |
| 14 | disability | DVA definition model exists; DVA consumers require source-first review; external statutory meaning remains opaque. |
| 15 | domestic relationship | Six DVA routes retained. Parent/parental-responsibility route now has `DVASection1ParentChildRelationshipEvidence`: same child identity for both parties, DVA child age, and each party's parent/parental-responsibility evidence. Respondent link binds the same relationship evidence and explicit same-child identity. Other route-specific consumer audit remains open. CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645) passed.
| 16 | domestic violence | Sixteen-form typed umbrella exists; respondent and s 1(2)(c) typed links are integrated. |
| 17 | economic abuse | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 18 | educator | DVA definition model exists; only DVA consumers count; external education enactments remain opaque. |
| 19 | elder abuse | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 20 | electronic communication | The typed definition composes the section 1 disclosure predicate and is consumed by harassment electronic-disclosure evidence and the s 5B(1) direction gateway. The s 5B(1)(b)(i) origin identity-number record is bound to the same communication identity. The sexual-harassment paragraph (b) electronic-disclosure route now requires typed electronic-communication evidence and a distinct disclosure-to-complainant fact. The intimidation paragraph (d) electronic-threat routes now require typed electronic-communication evidence, and the “causing a complainant to receive” mode separately requires the receipt fact. The s 5B(6)(a) removal-order provider/communication join is now represented by a typed host-or-disclose target link in `DVAActOnly/Section5BRemovalOrderLink.lean`; exact-head CI is pending. The s 7(1)(gA) protection-order electronic-communication term remains open for a separate typed consumer link. See `source/dva-section1-sexual-harassment-electronic-communication-link-2026-12-28.md`. |
| 21 | electronic communications identity number | Typed origin/destination distinction exists; s 5B use requires source-first review. |
| 22 | electronic communications network | Typed DVA/opaque-external alternatives exist; s 5B use requires source-first review. |
| 23 | electronic communications service | Typed DVA predicate exists; s 5B use requires source-first review. |
| 24 | electronic communications service provider | Typed DVA qualification exists; ss 5B and 17(3) require source-first review. |
| 25 | emergency monetary relief | Typed s 7(4) link exists; verify against the enacted DVA wording and same-party conditions. |
| 26 | emotional, verbal or psychological abuse | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 27 | expose a child to domestic violence | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 28 | functionary | Seven-route typed definition exists; ss 2A and 4(3) DVA consumers require source-first review. |
| 29 | harassment | Ten operational mechanisms across nine paragraphs are represented. Electronic communication evidence is typed and identity-bound to the section 1 disclosure model for the electronic-disclosure routes. Remaining DVA harassment consumers require source-first review. |
| 30 | health care personnel | DVA qualification model exists; DVA s 18B cross-reference remains opaque; other enactment content excluded. |
| 31 | integrated electronic repository | DVA definition model exists; ss 4, 4A, 5 and 6 consumers require source-first review; s 6A commencement remains unresolved absent permitted Act text. |
| 32 | intimidation | Paragraph (d)'s two electronic-threat routes now require typed section 1 electronic-communication evidence and retain the distinct threat-conveyance/complainant-receipt modes. The receipt mode requires a separate complainant-receipt fact; non-electronic intimidation routes do not inherit this condition. See `source/dva-section1-intimidation-electronic-communication-link-2026-12-28.md`. Other intimidation consumer composition remains subject to source-first review. |
| 33 | medical practitioner | DVA qualification model exists; external registration definition remains opaque. |
| 34 | member of the South African Police Service | DVA actor model exists; DVA consumers require source-first review; external membership law remains opaque. |
| 35 | Minister | **Consumer links implemented:** s 2A(1), 5B(9), 9(3)(b)(i), 18(2), 19(1), 19A(2). The Act-only core binds the defined Minister identity at each use; tariff amounts, Gazette determination contents, regulation contents and external NDPP qualification remain opaque/not modelled. Exact-head full CI [52215733573](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52215733573) passed at code head `cd02732de34c00d1cb701198bc331eb9566942b3` after correcting the s 19A(2) component-duty regression. Accepted. |
| 36 | official in the employ of a public health establishment | DVA qualification model exists; external definition remains opaque; DVA consumers require source-first review. |
| 37 | peace officer | DVA actor model exists; DVA consumers require source-first review; external qualification remains opaque. |
| 38 | physical abuse | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 39 | prescribed | The term points to excluded delegated material; retain only the DVA's literal opaque cross-reference where required. No form or regulation content is formalised. |
| 40 | protection order | DVA order model exists; DVA consumers require source-first review. |
| 41 | related person | DVA relationship model exists; DVA consumers require source-first review. |
| 42 | related person abuse | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 43 | residence | DVA residence model exists; DVA consumers require source-first review. |
| 44 | respondent | `DVASection1RespondentQualifies` now composes with typed domestic-violence evidence and the DVA complainant definition; parent/parental-responsibility route binds the same child and relationship evidence. Other DVA consumers require source-first review. CI [52219483645](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52219483645) passed.
| 45 | sexual abuse | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 46 | sexual harassment | The paragraph (b) electronic-communication-disclosed conduct kind now requires typed section 1 electronic-communication evidence and a separate fact that it was disclosed to the complainant. Ordinary communications sent/delivered do not inherit that electronic predicate. See `source/dva-section1-sexual-harassment-electronic-communication-link-2026-12-28.md`. Other sexual-harassment consumer links remain subject to source-first review. |
| 47 | sheriff | DVA actor model exists; DVA service consumers require source-first review. |
| 48 | social worker | DVA actor model exists; DVA consumers require source-first review; external registration/designation remains opaque. |
| 49 | spiritual abuse | Typed form predicate exists; DVA consumer composition requires source-first review. |
| 50 | third party actor | DVA outsider/attribution and typed-evidence links exist; DVA consumers require source-first review. |
| 51 | this Act | The literal “regulations” reference is represented only by `DVASection1ThisActExternalReference.regulations`; opaque, with no imported or formalised regulation content. |
| 52 | weapon | DVA weapon categories and ss 7/9/18 uses require source-first review; referenced Firearms Control Act content remains opaque. |

## Completed in this pass: Minister → s 2A(1)

Source: DVA s 2A(1), including both statutory designation alternatives and the Gazette-notice condition.

Implementation: `DVAActOnly/Section2AMinisterDesignationLink.lean`, imported by `DomesticViolenceActCore.lean`.

Positive and negative regressions cover the qualified Minister, same designating identity, same designated person, Gazette publication and identity mismatch. Exact-head CI [52214555718](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52214555718) is pending; do not count this increment as accepted until it passes.

## Next A5 execution

Continue the remaining section 1 definition-to-operative-use audit in enacted order. For the electronic-disclosure definition, the s 5B(1)(a) gateway and s 5B(1)(b)(i) origin-number consumer have now been source-checked and linked in the active DVA-only model. Continue the remaining definition consumer inventory and verify any other in-scope operative uses against the DVA text. Do not count an indirect module import as proof that a statutory consumer has been linked. Then proceed to the remaining definitions, correcting each matrix row only after its exact DVA consumer and identity requirements have been checked.

**A5 status remains partial.** This record deliberately distinguishes model existence from verified definition-to-operative-use closure.
