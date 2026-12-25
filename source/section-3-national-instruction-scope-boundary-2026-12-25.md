# Section 3(3)(c) — National Instruction 7/1999 scope boundary

**Date:** 25 December 2026  
**Scope:** DVA s 3(3)(c), s 18B(2)(d), and SAPS National Instruction 7/1999 V04.00 topic 3  
**Purpose:** prevent a SAPS-only operational instruction from being treated as the source of duties imposed on a non-SAPS peace officer.

## Source-grounded distinction

The current s 3(3) assistance route is imposed on a peace officer contemplated in s 3(1) or (2) who is **not** a SAPS member and responds to the incident. Paragraph (c) requires that officer to provide further assistance contemplated in s 18B. The s 3 actor qualification and non-SAPS condition are represented in `ArrestAndEntry.lean` and `WholeAct.lean`.

SAPS National Instruction 7/1999 V04.00 topic 3 defines its personnel scope as all SAPS members, expressly including reservists. The source and version audit records this scope; the formal scope predicate is `NationalInstructionApplies` in `NationalInstructionFrontMatter.lean`.

The two scopes do not coincide. National Instruction 7/1999 is not a general peace-officer instruction and cannot, merely by being an operational domestic-violence instrument, be treated as the legal source of the non-SAPS peace officer's s 3(3)(c) duties.

## Correct source hierarchy

- **Non-SAPS peace officer:** DVA s 3(3), including paragraph (c), read with the applicable s 18B framework and the actual s 18B directives.
- **SAPS member:** DVA duties plus the applicable SAPS National Instruction, subject to the Act's superior statutory requirements and any source conflicts.
- **Section 18B(2)(d):** the departmental directives must address scene assistance by SAPS members and peace officers to complainants and affected children. This is the relevant cross-actor content requirement; it does not expand National Instruction 7/1999's personnel scope.

## Formalisation consequence

The section 3(3)(c) bridge therefore links the non-SAPS peace-officer event to s 18B directive content. It does **not** import National Instruction 7/1999's topics as if they governed that officer. National Instruction 7/1999 remains relevant to the SAPS side of the scene-response interface and to the separately recorded s 3A / arrest wording conflicts.

The remaining National Instruction work should be a targeted interface and discrepancy review where SAPS rules interact with the Act—not an indiscriminate paragraph-by-paragraph transplant into the non-SAPS peace-officer model. The existing audit already records the material discrepancies in the s 3(2) arrest threshold and s 3A entry threshold, among other instrument issues.

## Outstanding evidence

The actual final s 18B directives, their Gazette publication, prior parliamentary submission, consultation records and operational contents remain unverified under U-003. This scope note does not infer that any particular department has complied or failed to comply.
