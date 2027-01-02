# U-379 — capture-consumer kind: cross-module use confirmed; removal rejected

**Date:** 2 January 2027  
**Workstream:** Batch 16E — unused-field / reverse-consumer audit  
**Disposition:** FALSE POSITIVE — field retained; no unused-field defect accepted. Restoration and all cross-module consumers verified by exact-head full CI [53354177557](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53354177557) at `cc72d95c8230e57cac454a59dea3e2737afce607`.

## Initial candidate

A same-module occurrence scan of `DVAActOnly/CaptureConsumers.lean` found `DVASection1CaptureConsumerFacts.consumerKind` only at its declaration and in the fixture constructor. The local predicate `DVASection1CaptureConsumerLinked` does not itself read this field. The first proposed correction removed the field and fixture parameter.

## Cross-module consumer discovered

The exact-head Lean build rejected that removal and identified consumers in other active modules:

- `DVAActOnly/Section4CaptureLifecycle.lean` reads `f.applicationCapture.consumerKind` and each capture's `consumerKind` to bind the facts to the correct s 4 application, s 4A monitoring notice and s 4 supporting-affidavit lifecycle slots. It also reads the field in the corresponding extraction/compliance projections.
- `DVAActOnly/Section13Section5LifecycleJoin.lean` sets and relies on `.section5InterimProtectionOrder` for the s 5 interim-order capture used by the s 13/s 5 lifecycle join.

The field therefore carries cross-module semantic context even though the local consumer predicate does not consume it.

## Correction and disposition

- Restored `consumerKind` on `DVASection1CaptureConsumerFacts`.
- Restored the private fixture helper's `kind` parameter and record assignment.
- Restored the explicit s 5 consumer-kind assignment in `Section13Section5LifecycleJoin.lean`.
- Retained the U-375 explicit clerk-qualification and stored-repository-identity arguments.
- No statutory predicate or source mapping was changed.

**Conclusion:** the original same-module static scan was insufficient to establish field non-use. U-379 is closed as a false positive, not as a code defect. This finding strengthens the U-157 rule: every candidate unused field must be searched across the complete active import graph before removal. The global 201-module audit remains open.
