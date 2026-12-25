# Section 1 “care giver” — definition and consumer audit

**Review date:** 24 December 2026  
**Statutory anchor:** DVA s 1(1), “care giver”, substituted by Act 14 of 2021 s 2.  
**Scope:** B1 text correspondence and A5 consumer mapping.

## Enacted definition

The current Gazette collation records the definition as a person **older than 18 years** who, in relation to a child, a person with a disability or an older person, either takes responsibility for meeting that person's daily needs **or** is in substantial contact with that person. The age condition is strictly greater than 18; the care and contact limbs are alternatives. The exact-text collation records no discrepancy against the repository transcription.

## Formal correspondence

The model has two complementary representations:

- `CareGiverDefinitionAssessment.Qualifies` in `DomesticViolence/Model.lean` explicitly includes the recipient-class condition, strict age threshold and alternative daily-needs/substantial-contact routes.
- `CareGiverQualification` / `IsDvaCareGiver` in `DomesticViolence/Definitions.lean` reuse `IsCareGiver`, avoiding a divergent second age or alternative-limb rule.

The typed evidence is embedded in `FunctionaryQualification`; `IsFunctionary` requires the care-giver route flag, matching embedded evidence and `IsDvaCareGiver`. The care-giver route is carried into the section 2A(2) functionary and section 4(3) representative links. The protected-person referent is now separately typed as child, person with a disability or older person; the disability route consumes `IsDvaDisability`, the child route consumes the under-eighteen definition, and the older-person route consumes the Older Persons Act qualification. Other functionary routes and the section 4(3) material-interest alternative remain independent.

## Boundary regressions and verification

The regression suite now additionally accepts each protected-person class and rejects an 18-year-old child referent, a disability referent that fails the DVA severity threshold and an older-person referent that fails the imported Older Persons Act qualification. The original age and care/contact boundaries remain. The new typed referent refinement is recorded in `source/section-1-care-giver-protected-person-class-link-2026-12-25.md`; exact-head CI is pending.

These predicates do not authenticate age, recipient class, care responsibility or contact in any real case. Those remain evidence inputs. The audit does not establish the status of external enactments defining older persons or disability.

## Disposition

B1 wording and the identified direct functionary consumers are reconciled at this bounded scope. The original age/contact and functionary-consumer work remains accepted; the new protected-person referent refinement is accepted by exact-head full CI [51807729837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807729837), including executable model inventory. See `source/section-1-care-giver-protected-person-class-link-2026-12-25.md`. Continue the section 1 audit in enacted order; preserve the separate external-law and factual-evidence dependencies.
