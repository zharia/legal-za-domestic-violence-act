# A5 Act-only consumer audit — weapon definition and operative uses

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “weapon”, inserted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 16. Effective interval unresolved under the permitted Act/amending-Act-only corpus; do not use proclamation-derived dates. Primary source/model reconciliation: `source/dva-section1-weapon-2026-12-27.md` and `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`.

## Source-first definition

The DVA definition has two mutually exclusive routes:
- paragraph (a): six named categories, each as defined in Firearms Control Act 2000 s 1; and
- paragraph (b): any other object likely to inflict grievous bodily harm OR a dangerous wound if used to commit an assault.

The paragraph (a) cross-reference is represented as one opaque external qualification. No Firearms Control Act category test or licensing rule is imported. Paragraph (b) excludes paragraph (a) objects and retains the two alternative likelihood outcomes.

## Direct Act-only consumers

1. **Section 7(2) additional-condition weapon-surrender term:** requires DVA-qualified weapon evidence, same weapon identity as the s 9 seizure reference, weapon in respondent possession/control and the relevant respondent identity. Existing positive and negative regressions reject a mismatched s 9 weapon identity.
2. **Section 9 seizure order and custody:** the seizure order binds the same weapon evidence and weapon identity, requires respondent possession/control, specification in the order and the DVA seizure ground. Later seizure, marking, custody and handling stages retain the weapon identity chain. Existing regressions cover the paragraph (b) residual object and reject missing possession/control.
3. **Section 18 prosecution aggravator:** a weapon-threat feature is linked to presence of an optional weapon-evidence record, and that record must satisfy the DVA weapon definition. Existing positive/negative regressions cover a qualifying residual object and an object meeting neither likelihood limb. The DVA model does not invent a separate threat-item identity absent a separate identity fact in the statutory evidence record.
4. **Section 9(3)(b)(i) Minister value reference:** requires a DVA-qualified weapon, the same weapon identity as the seized item, a qualified Minister, a Gazette-published determination and the court's opinion that the weapon's value is below the determined amount. Existing positive/negative identity regressions cover this route.

## Boundary

No Firearms Control Act contents, licensing conditions, weapon-use rules or external criminal-law definitions are imported. The DVA's own residual-object likelihood test remains separate from the opaque paragraph (a) cross-reference.

## Verification

The relevant modules are already integrated into the Act-only core. The full exact-head CI at code head `fdf1a52613d7ee5555e1d38602f8877c1903bf34`, run [52414710271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414710271), passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted.
