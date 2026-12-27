# B1 primary-source reconciliation — DVA section 1(1) "health care personnel"

**DVA anchor:** s 1(1), definition of "health care personnel"  
**Amendment:** Act 14 of 2021 s 2  
**Primary source:** GG 45824, printed p. 12  
**Exact-text source:** `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`, §3  
**Status:** exact Gazette/current-transcription match; cumulative Act-only model integrated and accepted in exact-head full CI 52186339431.

## Enacted hierarchy

One unnumbered definition parent, with no enacted paragraph children. The definition contains two cumulative requirements joined by "and who":
- external health-care-personnel classification under the expressly cited National Health Act definition;
- membership of a category/class designated as a functionary under a directive contemplated in DVA s 18B.

## Formalisation

`DVAActOnly/HealthCarePersonnel.lean` makes both requirements explicit and conjunctive. The functionary model consumes this nested typed record and binds its person identity to the functionary identity. A person cannot qualify on the external-definition input alone or on the designation input alone.

## Scope boundary

The external definition and directive designation are opaque inputs. No National Health Act text or directive content is imported. The DVA's own s 18B is retained only as the internal cross-reference named by the definition.
