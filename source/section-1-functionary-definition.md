# Section 1 — functionary definition audit

**Review date:** 19 December 2026  
**Primary source:** Domestic Violence Act 116 of 1998, section 1 definitions of “functionary”, “health care personnel”, “medical practitioner” and “official in the employ of a public health establishment”; sections 2A(1) and 18B.  
**Repository source text:** [consolidated Act text](domestic-violence-act-116-of-1998.md), section 1, and [section 2A text](domestic-violence-act-116-of-1998.md#2a-obligations-of-functionaries-relating-to-domestic-violence).

## Statutory route structure

The functionary definition is not a flat list of interchangeable occupations:

1. A medical practitioner must meet the incorporated Health Professions Act registration definition.
2. A social worker must meet the applicable incorporated legal classification.
3. An educator is directly enumerated.
4. A care giver must meet the DVA definition (including the strict age and alternative care/contact limbs already modelled).
5. Health-care personnel must both fall within the National Health Act definition and belong to a category/class designated as a functionary by the Director-General: Health under a section 18B directive.
6. An official employed by a public health establishment must both be employed by an establishment within the National Health Act definition and belong to a category/class designated by the Director-General: Health under a section 18B directive.
7. The Minister may, by Gazette notice under section 2A(1), designate another person belonging to a class/category or employed by a class/category of entities.

The two section 18B routes have separate qualification gates. A National Health Act professional category is not automatically a DVA functionary. Likewise, employment by a public health establishment alone is insufficient. The section 2A(1) route is distinct: it is a Ministerial Gazette designation, not a DG Health directive.

## Formal model

`DomesticViolence/Definitions.lean` now defines `FunctionaryQualification` and `IsFunctionary`. The model preserves each statutory route as a separate proposition and makes the designation conditions conjunctive with the relevant underlying class/employment condition. It does not invent the contents of any section 18B directive or Gazette designation; those remain evidence inputs.

`DomesticViolence/Verification.lean` includes derivation tests showing that, when all alternative routes are excluded, a health-care-personnel claimant must satisfy the DG Health category designation, and a public-health-establishment official must satisfy both employment and the DG Health category designation.

## Boundaries and remaining work

- Obtain and version the actual section 18B directives and any section 2A(1) designation notices before instantiating these evidence inputs for real classes.
- Verify incorporated definitions for medical practitioner, health-care personnel, public health establishment, social worker and educator against the operative versions of their external enactments.
- Audit functionary/reporting cross-links in sections 2A, 18B, prescribed forms and SAPS/departmental operational instruments.
- This note closes a targeted semantic increment only; it does not close A5, C5, C11, or the external-enactment workstream E1–E4.


## Incorporated National Health Act qualification detail

The model now separately represents (1) health-care personnel within the National Health Act s 1 definition and (2) officials employed by a qualifying public health establishment under that Act. Each is conjoined with the applicable DG Health section 18B category/class designation. The public-health-official route separately requires employment and a qualifying establishment. Positive and negative regressions demonstrate that neither National Health Act classification nor employment alone bypasses the designation gate. This does not resolve the content/version of any DG Health directive; that remains C5.


## Section 2A definition linkage — 20 December 2026

The statutory qualification routes above are now connected to the occupational-status input used by the section 2A(2) reporting model. `DomesticViolence/WholeAct.lean` defines `Section2AFunctionaryDefinitionLink`, requiring the report's `reporterIsFunctionary` proposition to be equivalent to `IsFunctionary` applied to the typed qualification record. Linked compliance also requires the full `Section2ACompliant` predicate. The link is deliberately evidentiary: it does not infer an individual's occupational status, establish that a Ministerial Gazette designation has been made, or supply the content of a section 18B directive.

Positive and negative regressions are in `DomesticViolence/Verification.lean`. The negative case rejects a report marked as made by a functionary where none of the statutory qualification routes is satisfied. The health-care regression preserves the NHA status plus DG Health designation conjunction. The source and model link is recorded in `docs/TRACEABILITY.md`. Exact-head CI passed for code commit `3ee0f3f9bc72b30c150c191f39e900e3b0edf24a` in run 50562917896; A5 remains partial.


## Section 1 Minister / section 2A(1) designation-issuer link — 22 December 2026

The DVA s 1 definition of “Minister” is “the Cabinet member responsible for the administration of justice”. Section 2A(1), inserted by Act 14 of 2021 s 4, authorises that Minister to designate another person by notice in the Gazette, either because the person belongs to a class/category of persons or is employed by a class/category of entities. Section 2A commenced on 14 April 2023 under Proclamation R.117 of 2023.

`DomesticViolence/WholeAct.lean` now defines `Section2AMinisterialDesignationDefinitionLink`. It ties the issuer to `MinisterQualification` / `IsDvaMinister`, checks the ministerial portfolio against the effective-dated responsibility history in `Institutions.lean`, requires the designation date to fall on/after s 2A commencement, and preserves the two statutory class/employment alternatives. It makes the same-Minister and same-designated-person correspondences explicit evidence inputs. The section 1(b) “other person” boundary is retained: the person must not already qualify through one of the directly enumerated section 1(a) routes.

`Verification.lean` covers both designation alternatives, projects the result to `IsFunctionary`, rejects a non-Minister, rejects a pre-commencement designation, rejects relabelling an already enumerated functionary as an “other person”, and rejects a missing same-person correspondence and a designation without Gazette publication. Exact-head Lean CI passed in [run 51043351530](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51043351530) for code commit `f65b8c4600791b33176727c8120deab721062064`.

**Evidence boundary:** the model defines the statutory proof obligations; it does not assert that a particular designation notice exists or that any real class/person has been designated. The existing bounded official-index search in `source/delegated-instrument-register-2026-12-19.md` did not locate a distinct s 2A(1) designation notice. That is not proof that no notice exists. No notice text or delegated instrument has been invented or formalised in this increment.


## Section 4(3) representative-applicant consumer

The section 1 `FunctionaryQualification` / `IsFunctionary` predicate is now connected to the s 4(3) route for a functionary applying on behalf of a complainant. `Section4RepresentativeFunctionaryDefinitionLink` in `WholeAct.lean` preserves the separate alternative for another person with a material interest and the existing consent/exception rules. Where the functionary route is relied upon, the applicant identity must match the qualified functionary record. Positive, unqualified, identity-mismatch and material-interest-alternative regressions pass in exact-head Lean CI run 51337315433.


## Canonical direct-route evidence enforcement — 23 December 2026

The original aggregate functionary link was strengthened after adversarial review found that the four direct occupational/care flags could still be asserted without their separately typed definitions. `FunctionaryQualification` now embeds optional `MedicalPractitionerQualification`, `SocialWorkerQualification`, `EducatorQualification` and `CareGiverQualification` evidence. `IsFunctionary` requires the route flag, a matching embedded evidence value and the corresponding definition predicate for each branch. The generic s 2A, s 4(3) and regulation 4 links therefore enforce these qualifications; the caller cannot bypass the requirement by avoiding a route-specific wrapper. Those wrappers also require equality with the embedded evidence. Four negative regressions reject bare route flags. Exact-head CI passed in run [51374992843](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51374992843) for code head `16c27471103dae5d06d6c647de7bb99a224b1ca3`.

The other routes remain distinct: health-care personnel still require the National Health Act classification plus DG Health designation; public-health-establishment officials still require qualifying employment and DG Health designation; and the section 2A(1) route still requires Ministerial Gazette designation. This closes the canonical direct-route evidence gap only. The actual content of designation instruments, external enactment versions and real-world occupational facts remain evidence/source dependencies.


## B1 source-unit hierarchy update — 25 December 2026

The definition is registered as one unnumbered parent with paragraphs (a) and (b) as children. Paragraph (a) retains the direct occupational categories and separate s 18B DG Health designation gates; paragraph (b) is the distinct s 2A(1) Ministerial Gazette designation route. The B1 locator and nested registers now record this hierarchy. Actual directive and designation notices remain external evidence obligations.


**Combined verification:** current functionary predicates are included in full CI pass [51771861073](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51771861073), code head `67a95ffc0d7e9756c59c4a2662b14e9f371fbbaf`. Actual external designation instruments remain open.
