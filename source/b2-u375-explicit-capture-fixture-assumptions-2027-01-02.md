# U-375 — explicit capture-consumer fixture assumptions

**Date:** 2 January 2027  
**Workstream:** Batch 16E — semantic-vacuity / unused-fact assurance  
**Status:** ACCEPTED — exact-head full CI [53351404994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53351404994) passed at `5d1c16a20492aa81f55a5d1f7dd282ef0ad6a41a`  
**Module:** `DVAActOnly/CaptureConsumers.lean`

## Finding

The private `captureConsumerFixture` helper defaulted `clerkQualified` to `True` and `storedRepositoryIdentity` to `repositoryIdentity`. These defaults were fixture conveniences, not independent statutory rules, but they silently supplied two positive facts whenever a fixture omitted them: the clerk's opaque s 13 appointment qualification and equality of the repository in which the document was stored.

## Correction

- Both fixture arguments are now required.
- All positive examples explicitly state `clerkQualified := True` positionally and pass the stored repository identity.
- The unqualified-clerk negative example explicitly passes `False` and the matching repository identity.
- The wrong-repository negative example explicitly passes a distinct stored-repository identity.
- No DVA predicate, source proposition, external qualification test or statutory condition changed.

This is a fixture-explicitness improvement: it prevents test authors from obtaining positive clerk/repository evidence by omitting inputs. The external appointment qualification and any directive-specified repository manner/format remain opaque DVA evidence inputs.

## Verification boundary

This is a bounded Batch 16E correction. The global audit across all 201 reachable DVA-only modules, including declaration/field semantic consumption and U-157 reverse consumer-edge closure, remains open.

**Verification:** exact-head full DVA-only CI [53351404994](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53351404994) passed the import-boundary, whitespace, proof-hygiene, pinned toolchain, full Lean build and executable model inventory stages.
