# Section 17(1)(d) — link the section 8(4)(a) false-statement offence to its affidavit

**Date:** 25 December 2026  
**DVA anchors:** s 17(1)(d), as substituted by Act 15 of 2023 s 19; s 8(4)(a).  
**Commencement:** 3 April 2024 for the substituted declaration alternative. Existing versioned offence model: `Section17FalseStatementVersionedFacts` and `Section17FalseStatementVersionedOffenceCommitted`.

## Gap

The existing s 17(1)(d) model correctly distinguishes the historical affidavit-only version, the Act 14 of 2021 affidavit route, and the Act 15 of 2023 addition of a declaration relating to any application under the Act. Material falsity and wilfulness remain cumulative. However, the section 8(4)(a) affidavit alternative was represented only by a Boolean; it was not joined to the affidavit actually presented with the warrant under section 8(4), nor to the complainant who made that affidavit.

## Implementation

Added `Section17Section8AffidavitFalseStatementLink` and `Section17Section8AffidavitFalseStatementLinkedOffenceCommitted` in `DomesticViolence/Offences.lean`.

The composed predicate requires:
- the existing s 17(1)(d) false-statement offence predicate, including material falsity and wilfulness;
- selection of the s 8(4)(a) affidavit alternative;
- presentation of the prescribed breach affidavit with the warrant in the section 8(4) process;
- the same affidavit identity across the offence and section 8 records; and
- the affidavit maker to be the complainant.

The new link does not alter the declaration alternative or the statutory temporal versions. It does not infer falsity from presentation or establish the real-world truth of a statement.

## Regressions

Positive same-affidavit/same-complainant case. Negative cases reject a mismatched affidavit, a different affidavit maker and an affidavit not presented with the warrant. Existing tests separately preserve the material-falsity and wilfulness requirements.

## Verification

Code head: `314e56d903f939761ea23a91aead63d1b1746935`. Exact-head CI queued. This closes only the s 8(4)(a) affidavit linkage; the declaration alternative's document/application identity and criminal proof boundaries remain open.


## Companion declaration route

The declaration alternative is now separately represented by `Section17ApplicationDeclarationEvidence`, `Section17ApplicationDeclarationFalseStatementLink` and `Section17ApplicationDeclarationLinkedOffenceCommitted`. It joins a post-3-April-2024 declaration to the same DVA application and declarant, while inheriting material-falsity and wilfulness from the versioned offence predicate. See `source/section-17-1-d-declaration-application-identity-link-2026-12-25.md`. Combined code head: `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`; exact-head CI pending.


## Combined exact-head verification — accepted bounded increment

Combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17` passed exact-head full CI [51688352232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688352232), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This accepts the affidavit and declaration identity interfaces within their stated limits; it does not establish real-world document authenticity or criminal proof.
