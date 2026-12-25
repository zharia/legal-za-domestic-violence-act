# Section 5B(11)(b) specified affidavit-route coverage

**Date:** 25 December 2026  
**DVA anchors:** s 5B(11)(b), read with ss 5B(1)(b), 5B(3)(b), 5B(6)(b) and 5B(6)(c).  
**Primary text:** `source/domestic-violence-act-116-of-1998.md`, s 5B(11)(b), read with the four cross-referenced affidavit provisions.

## Gap

The offence model already limited the false-statement route to a typed `Section5BFalseAffidavitRoute`, but the enumeration covered only the extension/cancellation application affidavit under s 5B(3)(b) and the provider's removal-order challenge affidavit under s 5B(6)(b). The enacted s 5B(11)(b) expressly also covers the direction-information affidavit under s 5B(1)(b) and additional evidence by affidavit requested under s 5B(6)(c).

## Implementation

Expanded `Section5BFalseAffidavitRoute` to four distinct constructors:

1. `directionInformationAffidavitUnder5B1b`;
2. `extensionOrCancellationApplicationUnder5B3b`;
3. `removalOrderVariationApplicationUnder5B6b`;
4. `additionalEvidenceAffidavitUnder5B6c`.

The subsection (6)(c) additional-evidence affidavit remains distinct from the provider's application affidavit under subsection (6)(b). The offence continues to require a false statement in a material respect, matching the enacted wording. No wilfulness requirement has been added: subsection (11)(b) does not state one. No general provider statement or unrelated affidavit route is introduced.

## Regressions

Positive cases cover all four specified affidavit routes; a negative case rejects a statement that is not false in a material respect. Exact-head full CI passed for code head `4c2f7f93f39f227ee3382df8330fa62e16968b72` in [run 51834564323](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51834564323), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Boundaries

This increment completes the statutory route enumeration only. It does not yet authenticate an affidavit document, bind the affidavit to the same direction/application/removal-order event, or establish that a statement is factually false. Those remain evidence and identity-continuity work.
