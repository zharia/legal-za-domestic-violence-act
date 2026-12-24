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

The typed evidence is embedded in `FunctionaryQualification`; `IsFunctionary` requires the care-giver route flag, matching embedded evidence and `IsDvaCareGiver`. The care-giver route is carried into the section 2A(2) functionary and section 4(3) representative links. Other functionary routes and the section 4(3) material-interest alternative remain independent.

## Boundary regressions and verification

The existing regression suite covers the strict over-18 condition, acceptance of substantial contact without daily-needs responsibility, rejection of age 18, and the section 2A / section 4(3) consumer links. Exact-head full CI passed in [run 51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843) for the strengthened canonical functionary route model. An earlier typed care-giver consumer tranche passed [run 51372834955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51372834955).

These predicates do not authenticate age, recipient class, care responsibility or contact in any real case. Those remain evidence inputs. The audit does not establish the status of external enactments defining older persons or disability.

## Disposition

B1 wording and the identified direct functionary consumers are reconciled at this bounded scope. No additional code change is required for the care-giver definition in this pass. Continue the section 1 audit in enacted order; preserve the separate external-law and factual-evidence dependencies.
