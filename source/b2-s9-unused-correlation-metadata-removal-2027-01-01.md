# Batch 16E — remove disconnected section 9 metadata fields

**Date:** 1 January 2027  
**Provision:** DVA s 9(3), substituted by Act 14 of 2021 s 15  
**Module:** `DVAActOnly/Section9WeaponSeizure.lean`  
**Scope:** Semantic-vacuity/unused-fact audit; no change to the substantive s 9(3) rules.

## Finding

The `DVASection9ParagraphBWeaponCustodyFacts` structure contained two numeric fields:

- `distinctiveMarkIdentity`; and
- `retentionPeriodIdentity`.

A whole-repository identifier search found each field only at its declaration and in the positive fixture. Neither field was consumed by the compliance predicate, a theorem, an active-core projection, or another module. They therefore represented disconnected metadata and could misleadingly suggest that the model established an identity join for the physical mark or court-determined retention period.

## Correction

Both fields and their fixture assignments were removed. The model continues to require:

- a distinctive identification mark to be assigned;
- the mark to be associated with the seized weapon through `distinctiveMarkWeaponIdentity = seizureOrderFacts.weaponIdentity`;
- the seized weapon to remain in police custody;
- the court to determine the retention period; and
- the retention-period court identity to equal the seizure-order court identity.

No arbitrary numeric identifier, uniqueness condition, or additional statutory record-keeping duty has been introduced. The correction removes unconsumed data rather than inventing a new legal requirement.

## Source boundary

The accepted s 9 collation records the paragraph (b) weapon-marking and court-determined retention-period requirements, but does not prescribe a numeric identifier for either the mark or the period. See `source/section-9-exact-gazette-collation.md`, especially the s 9(3) operation and version-boundary notes. The model retains the statutory propositions and removes only unsupported, unused metadata.

## Verification and disposition

The change is subject to exact-head full CI, including the proof-hole scan, pinned Lean/Lake resolution, full DVA-only build and executable model inventory. This is a bounded Batch 16E correction. It does not close the global Batch 16 audit, U-157 substantive assurance, commencement/interpretation holds or independent legal review.


## Exact-head acceptance

The initial code attempt at `f1b35980b27e33d34ad6c4dac78d8b862cef6247` failed executable model inventory because two stale fixture assignments remained after field removal. Those assignments were removed in corrective commit `471fddef853d64e048424b06c9ce5026da1ff7ba`. Exact-head full CI [53192880015](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53192880015) passed the DVA-only import boundary, pinned toolchain, whitespace validation, proof-hole scan, full Lean build and executable model inventory. **U-188 is closed** for this bounded technical correction.
