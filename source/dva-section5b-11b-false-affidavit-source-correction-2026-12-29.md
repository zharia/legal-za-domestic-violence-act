# Section 5B(11)(b) — false-affidavit offence source correction

**Date:** 29 December 2026  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 10 inserting DVA s 5B(11)(b), GG 45824, printed p. 38. The permitted DVA source transcription records the same four cross-references.

## Finding

The active predicate was commented and structured as though the offence concerned an affidavit under s 5B(2). That is incorrect. Section 5B(2) concerns service of the direction. Section 5B(11)(b) instead criminalises a materially false statement in an affidavit referred to in s 5B(1)(b), s 5B(3)(b), s 5B(6)(b) or s 5B(6)(c).

## Correction

Replaced the incorrect boolean source flag with the typed DVASection5BFalseAffidavitSource enumeration, containing exactly those four enacted affidavit routes. The offence predicate now requires membership in that source set and a statement false in a material respect. Added positive examples for all four sources and a negative example where material falsity is absent. Updated the s 17(3) offence composition fixture to use a typed s 5B(1)(b) affidavit source.

## Verification

Exact-head full CI [52588319476](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52588319476) passed at `c40fe1ab4c0edf52f5af13e3a72f1ede336d7854`, including the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

This correction does not close the remaining s 5B nested-unit semantic/source-version review, all s 17(3) penalty semantics, reverse traceability, or Stage 1.
