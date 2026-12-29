# Section 5B(8) named Director-General — office-identity correction

**Date:** 29 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 10 (insertion of DVA s 5B(8)(a), (c), (d)); GG 45824, printed pp. 36–38. The repository page-image collation confirms the enacted text on pp. 36 and 38.

## Finding

The existing s 5B(8) model represented the register, provider particulars, provider updates and availability to all courts, but its numeric directorGeneralIdentity was not constrained by the operative predicates. More importantly, the DVA names the office **Director-General: Communications and Digital Technologies** in s 5B(8)(a), (c) and (d). This is distinct from the unqualified term Director-General defined in s 1 as Director-General: Justice and Constitutional Development. Reusing the s 1 office would have been legally wrong; leaving the office unconstrained failed to formalise the named statutory actor.

## Correction

Added the separate type DVASection5BRegisterDirectorGeneralOffice. The register compilation/maintenance predicate, provider change-notification predicate and list-availability predicate now require that office. Added executable boundary examples for the office-specific predicates and retained the independent provider particulars, prescribed manner, undue-delay and all-courts conditions.

The model does not identify or authenticate the incumbent office-holder, nor import external public-service law. It models the DVA's named office only.

## Remaining Section 5B work

This correction is bounded to s 5B(8). The wider s 5B(1)–(12) per-unit semantic/source-version review, complete regression coverage and reverse traceability remain open. The effective interval for inserted s 5B remains unresolved under the binding source mandate because Act 14/2021 s 28(1) makes commencement proclamation-dependent and the proclamation is excluded from operative proof.

Exact-head full CI is required before acceptance.
