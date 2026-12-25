# Child identity and age continuity across sections 4(4) and 5(1A)

**Date:** 24 December 2026  
**Scope:** DVA s 1(1) “child”; ss 4(4), 5(1A)(a) and 5(1A)(b)  
**Status:** Accepted for the bounded s 4(4) and s 5(1A)(a)–(b) identity/age consumer links. Code head `3eb4f70392becf8afb8f82eb2e3e4ef55f072835`; exact-head full CI [51662262757](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51662262757) passed, including whitespace, proof-hole scan, Lake resolution, Lean build and executable model inventory. U-088 is resolved for this bounded statutory consumer gap; E2 Children's Act currency/designation and other child-term consumers remain separate.

## 1. Section 5(1A)(a): Family Advocate

Section5FamilyAdvocateChildIdentityLink now carries an explicit age input for the child whose welfare is investigated. Where the court orders the investigation, the affected-child identity and investigation-subject identity must match, and the age must satisfy the shared IsChild predicate (strictly under 18).

The route remains discretionary. If no investigation is ordered, neither the identity match nor the child-age condition is activated by this link. This does not establish the child's actual age; it formalises the statutory condition against the age input supplied to the model.

## 2. Section 5(1A)(b): designated social worker

Section5DesignatedSocialWorkerChildIdentityLink applies the same identity and age contract independently to the designated social-worker route. The proceedings child and care/protection-assessment child must match, and the supplied age must satisfy IsChild, but only when the court orders the investigation.

The separate appearance that the child is in need of care and protection, Children's Act s 47 designation, DVA social-worker qualification and contextual application remain distinct conditions. The model does not convert the “appears” threshold into a final Children’s Act finding.

## 3. Section 4(4): child application subject

Added Section4ChildApplicationSubjectLink. It composes the existing s 4(4) capacity predicate with two identity joins:
- the child whose age grounds the capacity route is the child named as the application subject;
- that application subject is the child identified in the application record.

The applicant need not be the child: the existing personal-application OR on-behalf route is preserved. The link does not equate the child with an adult representative applicant and does not import the separate s 4(1) complainant or s 4(3) representative-eligibility tests.

## 4. Regression coverage

Added executable examples for:
- valid 17-year-old Family Advocate and designated-worker routes;
- rejection of age 18 for each ordered investigation route;
- rejection of a different investigation/assessment child;
- no-order branches accepting age 18 and unmatched identity tokens, demonstrating that the discretionary route does not impose an inactive condition;
- s 4(4) application by a representative on behalf of a child;
- s 4(4) personal application by the child;
- mismatched application subject and mismatched application-record subject.

## 5. Boundaries and outstanding work

- Nat/identity tokens establish formal correlation only; they do not authenticate a real person's identity.
- IsChild tests the supplied age input; it does not verify source evidence for date of birth.
- The s 5 routes remain separate and discretionary.
- E2 verification of the incorporated Children’s Act effective version and s 47 designation regime remains open.
- U-088 is resolved for the identified s 4(4)/s 5(1A) identity-continuity gap. The wider child-term A5 inventory and E2 Children's Act version/designation verification remain open.
- U-087 has since been resolved for the DVA statutory lifecycle; authentication/admissibility/weight are not added as DVA elements.
