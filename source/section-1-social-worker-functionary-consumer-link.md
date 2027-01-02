# Section 1 social-worker definition → functionary routes

**Review date:** 23 December 2026  
**DVA anchors:** s 1(1), definitions of “social worker” and “functionary”; ss 2A(2) and 4(3).  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 2, Government Gazette 45824, 28 January 2022, printed p. 16; commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419.  
**Exact wording record:** `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`.

## Gap identified

The s 1 “social worker” definition requires registration under section 17 of the Social Service Professions Act 1978. The repository already had `SocialWorkerQualification` / `IsDvaSocialWorker`, and other specific consumers (including the s 5(1A)(b) investigation route and s 2B report-recipient routes) used that typed qualification.

However, `FunctionaryQualification.qualifiesAsSocialWorker` remained a bare proposition. Since “social worker” is also a direct s 1 functionary route, the aggregate functionary link at s 2A and the representative-applicant link at s 4(3) could accept that route without consuming the separately typed registration condition.

## Implemented connection

`WholeAct.lean` now defines `FunctionarySocialWorkerRouteCoherent`: when the social-worker functionary route is asserted, the corresponding `SocialWorkerQualification` must satisfy `IsDvaSocialWorker`.

- `Section2AFunctionarySocialWorkerDefinitionLink` carries the registration requirement through the section 2A reporter/functionary link.
- `Section4RepresentativeSocialWorkerDefinitionLink` carries the same requirement through the s 4(3) functionary representative route.
- The section 4(3) material-interest alternative remains independent. Other functionary routes are unchanged.

Projection theorems expose the registration requirement from both linked-compliance predicates.

## Regressions

`Verification.lean` covers the positive route projection, rejection of an asserted but unregistered social-worker route, and the registration projections through both section 2A and section 4(3) consumers.

## Evidence boundary and status

Registration, identity and occupational status remain evidence inputs. The model does not prove a real person's registration and does not formalise the Social Service Professions Act generally. This closes only the social-worker branch of the functionary definition-to-use gap. Incorporated-enactment version intervals, historical definitions, the 52-term consumer reconciliation and A1/A2/A3 source/commencement dependencies remain open.

Exact-head CI passed for regression head `ec2764228e05c3aea83db557c8242898647a89d1` in [run 51371759766](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51371759766): pinned Lean 4.19.0 installation, whitespace validation, proof-hole scan, Lake resolution, full formalisation build and executable model inventory all succeeded.


## Supersession and active DVA-only correction — 2 January 2027

This earlier record describes the legacy `DomesticViolence/WholeAct.lean` and `Verification.lean` bridge. Those mixed-scope modules are not evidence for the active DVA-only core and are not counted as current formalisation acceptance.

The active DVA-only correction is recorded in `source/dva-section1-social-worker-identity-bound-functionary-2027-01-02.md`. It introduces `DVASection1SocialWorkerFacts` in `DVAActOnly/Definitions.lean`, carries it into `DVASection1FunctionaryDetailedEvidence`, and requires the evidence identity to equal the functionary identity. The external registration qualification remains opaque. The active ss 2A, 2B, 4(3) and 18B(3) consumers use the detailed DVA-only model.
