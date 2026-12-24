# Section 1 “child” — definition and operative-use audit

**Review date:** 24 December 2026  
**Statutory anchor:** Domestic Violence Act 116 of 1998, s 1(1), definition of “child”, substituted by Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed p. 4.  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, subject to the proclamation's express exception for s 6A (not relevant to this definition).  
**Scope:** B1 definition parent and bounded A5 consumer audit.

## Enacted definition

The enacted text is: “child” means a person under the age of 18 years. The existing exact Gazette collation records the same wording in the current repository transcription. It is a single definition parent with no internal paragraph children. No additional age band, dependency test or guardian-consent requirement is introduced by this definition.

## Lean correspondence

`DomesticViolence/Model.lean` defines:

```lean
def IsChild (ageInYears : Nat) : Prop := ageInYears < 18
```

This is a strict threshold: 17 satisfies it; 18 does not. The predicate is an age qualification, not proof of a person's actual age or identity.

## Bounded operative-use map

- **Complainant child-in-care:** `ComplainantDefinitionAssessment.Qualifies` requires `IsChild` when the assessed person is not the principal complainant and relies on the child-in-care alternative. The principal complainant's relationship and domestic-violence status remain separate requirements.
- **Section 4(4) application capacity:** `Section4ChildApplicationCapacityAvailable` requires the child subject to be under 18 and separately permits the child to apply personally or through an identified representative. It does not import the s 4(1)(a) complainant definition as a substitute for the enacted “any child” language.
- **Section 7(5) address protection:** `Section7AddressProtectionDefinitionLink` consumes the age threshold when the child route is asserted and binds the child subject to the protected-address subject. This privacy effect remains distinct from application capacity.
- **National Instruction terminology:** `NIDefinedChild` aliases `IsChild`; this is a terminology mapping, not a new statutory power or duty.

## Boundary and limitations

The strict age boundary is explicit in the predicate. The model does not determine how age is proved, whether a date-of-birth record is authentic, or whether the person represented by an identity token is the same natural person in the world. Those are evidential and procedural matters. This audit does not claim that every child-related clause, external statute or prescribed form has been reconciled.

## Disposition

B1 parent/text correspondence and the identified core A5 consumers are reconciled at the bounded scope above. No Lean code change was required: the shared predicate already existed and is consumed by the identified models. Continue the section 1 audit in enacted order; keep the broader A5 audit, source-currency verification and independent legal review open.

## Additional identity-bound consumers — sections 4(4) and 5(1A) (24 December 2026)

The bounded consumer map now includes:
- `Section4ChildApplicationSubjectLink`: joins the under-18 child whose capacity grounds the application to the application subject and the child in the application record. It preserves personal and on-behalf applicant routes.
- `Section5FamilyAdvocateChildIdentityLink`: joins the affected child to the welfare-investigation subject and applies `IsChild` when the court orders the investigation.
- `Section5DesignatedSocialWorkerChildIdentityLink`: joins the proceedings child to the care/protection-assessment subject and applies `IsChild` when the court orders the investigation.

The s 5 age/identity conditions are conditional on an order; the no-order regressions deliberately permit an adult age input and mismatched tokens, preserving the statutory discretionary boundary. The s 5(1A)(b) “appears to be in need” assessment remains independent of age and is not converted into a final Children’s Act finding.

Implementation details: `source/section-4-5-child-identity-age-continuity-2026-12-24.md`. This does not complete A5 or E2 and does not authenticate supplied age/identity inputs.
