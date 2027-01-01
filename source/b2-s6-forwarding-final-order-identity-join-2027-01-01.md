# Batch 16B — s 6(6)(a) forwarding record joined to the final-order lifecycle

**Date:** 1 January 2027  
**Provision:** DVA s 6(6)(a)  
**Modules:** `DVAActOnly/Section6CaptureLifecycle.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

The s 6 final-order capture lifecycle carried both `forwardingFacts.finalOrderIdentity` and its own `finalOrderIdentity`. The forwarding record's identity was used by the s 1 prescribed-manner evidence link, while the lifecycle separately bound the forwarded-order identity, service identities and captured final-order document. The lifecycle predicate did not explicitly require the forwarding-facts identity to equal the lifecycle final-order identity. A forwarding prescribed-use record could therefore be correlated to a different order without the lifecycle rejecting the mismatch.

## Correction

The s 6 final-order lifecycle now requires:

`forwardingFacts.finalOrderIdentity = finalOrderIdentity`.

Added a positive extraction theorem, a negative mismatch-rejection theorem, and a negative executable regression changing the forwarding record identity while retaining the lifecycle's order identity. The active core exposes the equality.

This is an internal correlation join between two existing s 6 records. It does not create a statutory numeric identifier, require distinct identities, or alter the forwarding trigger, recipient, immediacy or prescribed-manner requirements.

## Verification

Code commits: `2e01cd808b8b5291b73a4b714510d9cffa9f580f` (lifecycle predicate and regression), `9bde64cf37fedb0e5f26f1201734e0f99161c036` (active-core projection), and `bd50951cea807ad935a4e25e14b424abb97b80d1` (corrected the existing issuing-court projection after the new final conjunct changed its tuple shape). The initial exact-head attempts [53193718241](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193718241) and [53193745768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193745768) exposed that projection defect; it was corrected without weakening the new identity join. Exact-head full CI [53193943686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53193943686) passed the DVA-only boundary, whitespace, proof-hole scan, pinned toolchain, full Lean build and executable model inventory. **U-190 is closed** for this bounded s 6 forwarding/order continuity correction.

This bounded join does not close Batch 16B globally, Batch 16A/16C/16D/16E/16F, U-157 substantive assurance, legal/commencement holds or independent South African legal review.
