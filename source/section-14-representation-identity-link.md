# Section 14 representation — party and representative identity link

**Date:** 23 December 2026  
**Branch:** `main`  
**Status:** Implemented; included in successful exact-head Lean CI run [51424260633](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51424260633), against main/code head `dc0172f7a271eb1d2675cc1d71d848a068ab6273`. This verifies compilation and configured regressions, not full legal/source closure of s 14. The remaining qualification-source boundary is still open.nted; exact-head Lean CI pending.

## Rule

DVA section 14 provides that any party to proceedings under the Act may be represented by a legal representative. The entitlement is permissive, not compulsory. The refinement distinguishes the party invoking the entitlement from the person acting as representative.

## Lean refinement

- `Section14RepresentationIdentityLink` records the proceeding-party identity, the identity of the party being represented, the representative identity and the representative's legal-representative qualification.
- `Section14RepresentationIdentityLinkedPermitted` requires the represented party to be the party to the proceeding and requires the representative to satisfy the legal-representative predicate.
- A projection theorem extracts both constraints.
- Verification regressions reject a substituted party and a person not satisfying the legal-representative qualification.

The qualification is an explicit input. The DVA does not itself supply a complete definition of “legal representative”; the model does not invent one or import an entire external professional-regulation regime. The relevant external qualification boundary remains to be source-anchored if the formalisation later requires a closed classification.

## Limits and verification

This is a refinement of s 14's representation relation, not a claim that all questions of representation, authority, mandate or professional status have been resolved.

Model commit: `6bab9b4ae72dbbb623c0a74ae69505cad47ff578`  
Regression commit: `91bff88c3e3198e2277f63fc18793b12922ffac3`  
CI: [run 51423202048](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51423202048), queued when recorded.
