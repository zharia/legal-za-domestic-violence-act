# Batch 16F — Section 11 publication restrictions: independent and conditional triggers

**Date:** 2 January 2027  
**Provision:** DVA s 11(2)(a)–(b)  
**Module:** `DVAActOnly/Section11AttendancePublication.lean`

## Source rule distinction

The current substituted s 11(2)(a) identity-publication prohibition and the discretionary s 11(2)(b) court direction are separate statutory routes:

- Paragraph (a) concerns publication that might directly or indirectly reveal the identity of a party. Its application is conditional on publication; it does not depend on a discretionary court direction.
- Paragraph (b) requires a court direction, satisfaction that the direction is in the interests of justice, and information relating to proceedings under the Act. The direction's application is conditional on publication and is subject to the bona fide law-report proviso.
- The s 11(2)(b) court qualification and interests-of-justice conditions must not be imposed when no direction is made.

The substituted s 11(2) commencement interval remains unresolved under the project's permitted-source boundary. This increment does not decide that interval or purport to resolve U-096.

## Finding and correction

The existing predicates expressed the two routes separately, but the executable model inventory lacked named positive/negative witnesses for the key no-direction boundary. Added:

1. `dva_s11_no_direction_does_not_require_qualified_court`: an otherwise lawful publication remains compliant when no s 11(2)(b) direction exists, even where the supplied court facts do not qualify and the interests-of-justice proposition is false.
2. `dva_s11_no_publication_does_not_trigger_identity_prohibition`: potentially identifying information does not itself engage the s 11(2)(a) publication restriction where no publication occurs.
3. `dva_s11_identity_prohibition_applies_without_court_direction`: publication that might directly reveal a party's identity remains non-compliant even when no discretionary direction exists.

These are regression witnesses over the existing statutory predicates. No condition was added or removed from either predicate, and no commencement conclusion was inferred.

## Verification

Implementation commit: `062db1bac9e3a677be8f24094820c10054ea4cb9`. Exact-head full CI [53226953447](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53226953447) completed successfully. All gates passed, including executable model inventory. U-238 is accepted for this bounded trigger-independence regression.

## Remaining scope

This closes no statutory interpretation or commencement hold. The s 11(2) commencement interval remains separately unresolved under the permitted-source boundary. U-096 is a distinct s 18(1) trailing-authorisation interpretation question. Global Batch 16A–16F, A5/U-157 and independent qualified South African legal review remain open. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
