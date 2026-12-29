# Exact-head repair gate — 29 December 2026

**Repository:** `zharia/legal-za-domestic-violence-act`  
**Branch:** `main` only  
**Inspected head:** `bc1aae679ec61d06959cebbeccaca4ee1f7d659f`  
**CI:** [run 52512968545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52512968545) — failed.  
**Status:** active repair required; this is not a completion declaration.

## Verified state

The current main-branch workflow completed the following steps successfully:

1. Checkout and pinned Lean toolchain installation.
2. Patch-whitespace validation.
3. Rejection scan for admitted proofs and proof-hole shortcuts.
4. Lake workspace resolution.
5. Full Lean compilation.

The workflow then failed during **Execute model inventory**. Therefore the current head is not accepted, notwithstanding successful compilation.

## Exact failures at the inspected head

### 1. Section 5C

File: `DVAActOnly/Section5CExistingAndReciprocalOrders.lean`

- Line 77: invalid field notation in the projection from `DVASection5CPendingApplicationsDuty`.
- Lines 186 and 199: invalid projections in the urgent-override negative regressions.
- Line 422: unresolved proof in the different-parties fixture.

The duty is a right-associated conjunction ending in a conditional obligation. The current projection chains overrun the conjunction structure. Correct the projections by destructuring the conjunction explicitly, and repair the different-parties fixture without weakening the same-party trigger or the independent complainant-qualification requirements.

### 2. Sections 5–6

File: `DVAActOnly/Section5And6ProtectionOrders.lean`

The model-inventory build reports unresolved goals at lines:

`1289, 1344, 1407, 1479, 1543, 1600, 1654, 3447, 3546, 3648, 3749, 3851, 3913, 4020, 4122, 4179`.

The remaining goals expose the DVA complainant/evidence identity and evidence-form projections inside the newly composed respondent/domestic-violence evidence links. Repair the shared fixture/proof composition at its source, then retain the positive, negative and mismatch regressions. Do not suppress the goals, weaken the statutory identity join, or replace the affected examples with trivial propositions.

### 3. Section 18

The section 18 parser/proof failures observed on the preceding commit `d0ff91b80c9afa5b4702a918906e1098b78d650c` are not listed as failures in the exact-head run for `bc1aae6`. The later indentation correction therefore appears to have removed that parser failure. Section 18 still requires a fresh semantic and regression review under the controlling plan; this note does not mark it legally accepted.

## Ordered work remaining

1. Restore a passing exact-head full CI run, including executable model inventory, by repairing the Section 5C and Sections 5–6 failures above.
2. Re-run and record exact-head CI after each substantive repair; do not accept compile-only success.
3. Continue the controlling 11-stage plan in order: close Stage 1 semantic dispositions and reverse traceability; then complete Stages 2–11 without skipping or substituting tasks.
4. Synchronise the README, outstanding-work checklist, aggregate plan, traceability, unresolved-issues register and progress ledger as each gate closes.
5. Preserve all permitted-source restrictions and retain genuinely unresolved questions (including U-083, U-096, the s 7(2)(a)(i)–(ii) conjunction, and commencement intervals not established by permitted enacted texts).
6. Obtain independent legal review as required by Stage 10. A technical build cannot satisfy this gate.

## Acceptance rule

This repair gate closes only when the current `main` head passes whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory. That closes the immediate technical gate only. The project itself remains incomplete until all eleven stages and their stated acceptance criteria are closed, with any genuinely unresolvable issue explicitly bounded and recorded.


## Subsequent repair work — 29 December 2026

The first repair tranche has been committed directly to `main`:

- Commit `95939b94f4c082094c2c862d991a0e98ef6cfaee`: corrected the s 5C conjunction projection chains and supplied a complainant-evidence fixture whose identities match the deliberately different parties in the negative scenario. Exact-head CI [52539210870](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52539210870) was running at the time this update was written.
- Commit `f30b2228ce4944363f3004da3de47a50480fcb7e`: added the shared s 5–6 domestic-violence facts definition to the relevant simplification sets, addressing the repeated residual identity/form projections in the model-inventory examples. Exact-head CI [52539262056](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52539262056) was running at the time this update was written.

These are implementation corrections, not accepted closures. The s 5C and s 5–6 regressions remain unaccepted until the exact-head executable model inventory passes. The controlling Stage 1 semantic audit and Stages 2–11 remain open.


## Second repair tranche — exact CI findings and corrections

The first two repair commits did not pass executable model inventory. The failures were read from the exact workflow logs, not inferred:

- Run [52539210870](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52539210870) at `95939b9` showed that the s 5C urgent-override projection was still incorrect and that the different-parties fixture still lacked matching evidence for its changed identities. The sections 5–6 residual goals were unchanged.
- Run [52539262056](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52539262056) at `f30b222` showed the sections 5–6 residual goals reduce to the unexpanded `DVASection1CoerciveBehaviourQualifies` predicate. The s 5C projection/fixture defects also remained in that commit.

Corrections subsequently committed:

- `df49e64fa4340a24a49bb5425b170a7c38b937da`: the s 5C override regressions now project the returned triple directly (`urgent`, `limited period`, `opportunity)); the different-parties fixture now updates its other complainant evidence to the same 99/98 identities as its party fields. Exact-head run [52539474998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52539474998) was still executing model inventory when this update was made.
- `8ca32e7fb8f21fadd1928252407400294632103b`: added `DVASection1CoerciveBehaviourQualifies` to the affected sections 5–6 simplification sets. Exact-head run [52539517318](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52539517318) was queued.
- `e04212d4035f4bdc19ac93fc22f3c4d28723dc37`: corrected the final s 5C projection depths after checking the theorem's right-associated conjunction structure. Exact-head run [52539549005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52539549005) was queued.

**Acceptance remains withheld.** The next controlling result is the exact-head CI for the latest code commit, and its model-inventory output must be inspected. The project remains incomplete and Stage 1 remains open.


## Third repair tranche — capture lifecycle identity joins

The executable model inventory at `ddc9d8237d272ec29850ea411393fe6f91de8af1` advanced beyond the s 5C and s 5–6 protection-order examples and exposed further defects:

- `DVAActOnly/Section5CaptureLifecycle.lean`: the interim-order evidence link omitted its required `complainantEvidence` field. Lean inserted a proof hole during elaboration, which caused the positive and two negative capture examples to inherit `sorry` warnings. The fixture now supplies a direct DVA complainant whose person, respondent, relationship and domestic-violence evidence identities match the order and respondent facts. The proof simplification explicitly unfolds the complainant qualification and primary identity/relationship projections.
- `DVAActOnly/Section6CaptureLifecycle.lean`: the hearing-evidence fixture's simplification did not unfold its named complainant-evidence definition or the direct-complainant predicate. The five affected proof blocks now unfold those facts and the predicate explicitly; this preserves the typed complainant/evidence join rather than weakening it.

Commits:
- `cfa3ad3f9c334e6eada9f40d736bfd9f5a2c0c78` — section 5 typed complainant evidence fixture.
- `ed8ad85b5f825d35741d630175f9387f7ab2c0ee` — section 6 complainant evidence unfolding.

Exact-head CI:
- [Run 52540232437](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52540232437) — at `cfa3ad3`; full Lean build passed, executable model inventory was still running at the time of this update.
- [Run 52540246529](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52540246529) — at `ed8ad85`; full Lean build passed, executable model inventory was still running at the time of this update.

Neither run is accepted until the full workflow completes successfully. The project remains incomplete; this tranche closes no statutory stage.


### Follow-up from the capture lifecycle runs

The two runs recorded above completed unsuccessfully:

- [52540232437](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52540232437), at `cfa3ad3`, still left the section 5 primary complainant identity projection and the section 6 direct complainant predicate/identity projection opaque to `simp`.
- [52540246529](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52540246529), at `ed8ad85`, reported the same two proof goals. This confirms the prior section 6 unfolding alone was insufficient.

The follow-up correction explicitly unfolds `DVASection1ComplainantPersonIdentity` in the three section 5 capture examples and ten section 6 capture examples:

- `d06d82ba5e469918df399ce763b79e8bad018d3e` — section 5 identity projection.
- `c0b0dfb26e240a0804cfb7c36f87d82664884a4b` — section 6 identity projection.

[Exact-head CI run 52540462783](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52540462783) was queued for the first follow-up commit when this note was written. It must be inspected, as must the later run for `c0b0dfb`. The correction is not accepted before the latest exact-head run passes all gates.


### Section 5 capture proof completion correction

The exact-head run at `c0b0dfb` confirmed that all five section 6 capture-evidence regressions compiled successfully. Section 5 still had one residual goal: the respondent-to-complainant definition-link predicate itself had not been unfolded, despite its underlying typed predicates and identity projections being present. This was a proof transparency defect, not a reason to remove the complainant qualification or party-identity requirements.

Commit `c617a3730486b713a8b6bd4add702cecc56e33eb` adds `DVASection1RespondentComplainantDefinitionLinkQualifies` to the simplification sets for all three section 5 capture examples. The correction is awaiting its own exact-head full CI result.


### Core theorem projections after capture-link repairs

The section 5 and section 6 capture lifecycle modules both compiled successfully at `c617a37`. The inventory then reached `DomesticViolenceActCore.lean` and found four downstream projection errors in three wrappers:

- s 7(1)(c): the source theorem now also returns DVA complainant qualification and same-person identity; the core wrapper's old tuple destructuring shifted the shared-residence proof into the complainant slot.
- s 10(1)(a): the source predicate now includes court qualification, DVA complainant qualification, complainant identity and applicant/other-party identity joins. The core wrapper destructured the expanded conjunction using the old positions.
- s 13(2): the source theorem now returns complainant qualification and identity continuity for the complainant beneficiary branch; the core wrapper still declared the older, weaker match type.

Commit `81a4fa6c78ec4d727cd6657dbd5499485013fe11` updates the three core theorem projections to preserve the expanded legal obligations, rather than discarding them or weakening the source predicates. Exact-head CI for this commit is queued as [run 52541025228](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52541025228). Acceptance remains withheld pending the full workflow and model inventory.


## Technical repair gate — closed at verified code head

[Exact-head full CI run 52541025228](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52541025228) completed successfully at code commit `81a4fa6c78ec4d727cd6657dbd5499485013fe11`.

All required steps passed:

1. Pinned Lean toolchain installation.
2. Patch-whitespace validation.
3. Rejection of admitted proofs and proof-hole shortcuts.
4. Lake workspace resolution.
5. Full Lean build.
6. Executable model inventory.

The final inventory run confirms the section 5 capture evidence fixture, section 6 capture evidence regressions, and the downstream section 7, 10 and 13 core theorem projections all compile and execute. The s 5C and s 5–6 protection-order fixes also remain included in this verified code head.

**Disposition:** the immediate technical repair gate is closed at `81a4fa6`. This is not Stage 1 acceptance and is not whole-Act completion. Stage 1 semantic disposition, source/version proofing, per-unit Lean coverage and reverse traceability remain open; Stages 2–11 remain open and must proceed in the controlling order.


## Fourth repair tranche — section 12 temporal-model dependency repair (29 December 2026)

The section 12 jurisdiction model intentionally distinguishes original and substituted text versions without asserting an effective interval that the permitted DVA/amending-Act source corpus does not establish. A later edit removed the obsolete `jurisdictionDateYYYYMMDD` field from `DVASection12JurisdictionFacts`, but three consumers retained stale record fields and date-equality assumptions. These were repaired rather than restoring unsupported commencement dates:

- `DVAActOnly/Section12ComplainantLink.lean`: removed the obsolete 2022 date from the substituted-version fixture.
- `DVAActOnly/Section12RespondentLink.lean`: removed the obsolete 2022 date from the substituted-version fixture.
- `DVAActOnly/Section4Applications.lean`: removed the unsupported jurisdiction/application-date coupling from both ordinary and representative lodgement predicates and their fixtures; retained text-version, jurisdiction, court, basis and party-identity conditions. The resulting conjunction projections were corrected to match the new predicate shape.
- `DVAActOnly/Section4CaptureLifecycle.lean`: removed the remaining obsolete date fields from ordinary and representative capture fixtures.

Commits on `main`: `441b3be3c0a8eb2f6594314a9ed2db7016f504bd`, `35f5051aaac67a9b92b1b479d901f502340750cb`, and `cfa406f7ceb2205de435bfd46cf2f384bc5235a2`.

Exact-head CI evidence:
- [Run 52562799849](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52562799849) at `441b3be`: import boundary, whitespace, proof-hole scan, Lake resolution and full Lean build passed; executable model inventory failed on stale Section 4 theorem projections.
- [Run 52563050607](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563050607) at `35f5051`: full Lean build passed; executable model inventory found stale date fields in `Section4CaptureLifecycle.lean`. The final fixture correction is committed at `cfa406f`; exact-head CI for that code head is not yet recorded here.

**Acceptance:** withheld. The Section 13 modules and repaired Section 4 application module compiled in the inventory, but the full executable inventory has not yet passed after the final capture-fixture correction. The DVA-only scope, commencement uncertainty and Stage 1–11 completion plan remain unchanged.


## Acceptance update — exact-head repair gate closed (29 December 2026)

The final capture-fixture correction at `cfa406f7ceb2205de435bfd46cf2f384bc5235a2` passed exact-head full CI [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989): DVA-only import boundary, pinned Lean installation, whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory all succeeded. The synchronised documentation head `89e8c01ff19943c8b63d0228601a5fc4d0a879e2` independently passed the same complete workflow in [52563730613](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563730613).

**Disposition:** immediate technical repair gate accepted at `cfa406f`; documentation head independently verified at `89e8c01`. This does not close the whole-Act Stage 1 audit or any of Stages 2–11. Section 12 text-version distinctions remain without invented effective dates. Section 13's three latest semantic joins are included in the passing executable inventory.
