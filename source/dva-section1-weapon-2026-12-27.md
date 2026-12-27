# DVA section 1 weapon — Act-only formalisation — 27 December 2026

## Source

The definition is in DVA section 1(1), substituted by Act 14 of 2021, section 2. The exact enacted wording and current transcription match are recorded in `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`, section 4.

The definition has two top-level alternatives:

- **Paragraph (a):** airgun, ammunition, imitation firearm, muzzle loading firearm, firearm or handgun, each “as defined in section 1 of the Firearms Control Act, 2000”.
- **Paragraph (b):** any other object likely to inflict grievous bodily harm OR a dangerous wound if used to commit an assault.

Paragraph (b)'s “other than that which is referred to in paragraph (a)” expressly excludes paragraph (a) objects from the residual-object route.

## DVA-only formalisation

Added `DVAActOnly/Weapon.lean`, imported into `DomesticViolenceActCore`, and exposed in the executable inventory.

The model records six named paragraph (a) categories and one residual paragraph (b) category. The Firearms Control Act section 1 qualification is a single opaque input; no category definition, threshold or rule from that Act is imported. For paragraph (b), the DVA's own likelihood condition is represented as two distinct propositions joined by OR: likely grievous bodily harm if used to commit an assault, OR likely a dangerous wound if so used. The model does not collapse the two statutory outcomes into a single undifferentiated Boolean. The class constructors keep the two statutory routes disjoint.

The module carries an item identity for later DVA-consumer linkage. Regressions accept each of the six external-class routes only with the opaque qualification, accept the residual route only with the DVA likelihood input, and reject unqualified instances of both routes.

## Scope boundary

No Firearms Control Act content is formalised. The DVA's reference remains opaque. The module does not import weapon licensing, possession, seizure or criminal-law rules from outside the DVA; any later consumer link must be grounded independently in the relevant DVA provision.

## Verification

Core integration and executable inventory are committed. Exact-head full CI is pending; no acceptance claim is made until the complete DVA-only Lean build and executable inventory pass.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports seven weapon classes and six paragraph (a) externally referenced classes. Exact-head full CI [52175429146](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52175429146) passed at code head `4a6e61105711c905d1f0cfe56649d29336325498`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
