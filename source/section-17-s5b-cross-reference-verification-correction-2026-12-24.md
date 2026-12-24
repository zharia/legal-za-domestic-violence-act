# Section 17(3) / section 5B cross-reference — correction of U-077

**Review date:** 24 December 2026  
**Status:** Primary-source discrepancy claim corrected; U-077 resolved as a repository source-note/model error, not an enacted statutory anomaly.  
**Authorities:** Act 14 of 2021, s 8 (inserting DVA s 5B) and s 22 (substituting DVA s 17), GG 45824, printed pp. 34–38 and 56; Department of Justice consolidated DVA updated to GG 48419.

## 1. Verified enacted wording

A direct re-check of the official Act 14/2021 Gazette PDF, section 22, printed p. 56, shows s 17(3) referring to an offence under **section 5B(11)(a), (b), (c) or (d)**. The same official Gazette's inserted s 5B places the four provider/employee offence-creating paragraphs at s 5B(11)(a)–(d).

The Department of Justice consolidation updated to GG 48419 independently reproduces s 17(3)'s reference to **section 5B(11)(a), (b), (c) or (d)** and contains the four corresponding offence paragraphs at s 5B(11)(a)–(d).

Primary-source locators:
- Act 14/2021 s 22, printed p. 56, PDF text lines 1866–1874: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Act 14/2021 s 8, insertion of s 5B, printed pp. 34–38, including s 5B(11)(a)–(d): same official Gazette PDF.
- Department of Justice consolidated DVA, updated to GG 48419, s 5B(11) and s 17(3), PDF text lines 739–749 and 1140–1145: https://www.justice.gov.za/legislation/acts/1998-116.pdf

## 2. Error identified

The current working transcription in `source/domestic-violence-act-116-of-1998.md` correctly states s 17(3)'s reference as s 5B(11)(a)–(d).

The error was introduced in the source/audit narrative and Lean reference model:
- `source/section-17-exact-gazette-collation.md` incorrectly asserted that s 17(3) referred to s 5B(1)(a)–(d);
- `source/section-17-b1-hierarchy-validation-2026-12-23.md` repeated that mistaken assertion;
- U-077 and downstream crosswalk/README/handoff entries repeated the false discrepancy; and
- `DomesticViolence/Offences.lean` encoded a false distinction between the s 17(3) enacted reference (s 5B(1)) and the actual offence paragraphs (s 5B(11)).

The initial replacement text quoted in the exact collation already showed s 5B(11). The later “fresh check” paragraph contradicted that quoted primary text. The official Gazette and consolidated Act resolve the contradiction in favour of s 5B(11).

## 3. Correct formalisation

The model now records the enacted s 17(3) reference as s 5B(11)(a)–(d), matching the offence-creating paragraphs. The two previously separate locator types are retained to distinguish the reference occurrence in s 17(3) from the offence-unit locator set, but the corresponding four entries now match exactly. A theorem/regression records this equality.

No correction is made to the enacted Act text. No s 17(3) penalty scope is inferred beyond the actual s 5B(11)(a)–(d) reference. The provider/employee actor distinction and their different penalty consequences remain unchanged. The B1 source-unit ledger also now records the unnumbered s 17(1) offence-consequence phrase and the unnumbered s 17(3) actor-penalty connector as separate operative source units.

## 4. Disposition

- [x] Recheck Act 14/2021 s 22, printed p. 56, against the exact enacted wording.
- [x] Recheck the inserted s 5B offence paragraphs under Act 14/2021 s 8.
- [x] Cross-check the current official consolidated DVA.
- [x] Confirm the current working transcription already matches both sources.
- [x] Correct the Lean reference model and its regression.
- [x] Correct the section 17 exact collation, B1 hierarchy note, AR-080 crosswalk and U-077 record.
- [x] Add the two unnumbered s 17(1)/s 17(3) penalty connectors to the B1 source-unit ledger.
- [x] Run exact-head full CI for the corrected model and verification: [run 51634289768](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51634289768), code head `5a9ec87848639f58846343d039df761b9dae46a9`; whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed.
- [ ] Independent South African legal review remains outstanding.

**Conclusion:** U-077 is resolved as a documentation/model error. There is no enacted s 17(3) cross-reference mismatch between s 5B(1) and s 5B(11). The section 17 penalty application to the four s 5B(11) offences is directly supported by the literal enacted cross-reference.
