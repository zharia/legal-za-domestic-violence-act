# Section 18B — integrated directive compliance, consultation identity and content

**Date:** 24 December 2026  
**Provision:** DVA s 18B(1)–(4), inserted by Act 14 of 2021 s 24, GG 45824, printed folios 58–60; effective 14 April 2023 under Proclamation R.117, GG 48419.

## Integrated legal model

The earlier refinements separately modelled the five departmental issuers, the consultation classes and the required operational subject matter. Separate compliance predicates could nevertheless be satisfied by evidence relating to different directive sets. \`Section18BFullDirectiveComplianceLink\` now composes:

1. the exact five departmental issuers, each qualified for its department, same-person issuer identity and one joint directive-set identity;
2. all seven Cabinet portfolios and all three additional offices, with qualification and same-person consultation identity;
3. equality between the consultation's directive-set identity and the joint issuing set;
4. equality of the lifecycle evidence attached to the consultation and issuance records; and
5. completeness of every mandatory operational-content cluster under s 18B(2)(a)–(h) and the disciplinary safeguard in s 18B(3).

\`Section18BFullDirectiveCompliant\` is the integrated acceptance predicate. It does not infer that the actual directives exist; all actual issuer, consultation, Gazette and parliamentary evidence remains explicit input.

## Content regressions

The verification suite now rejects missing:
- services for child complainants;
- services for adult complainants;
- peace-officer assistance to affected children at the scene;
- identification of an institution for complaints against SAPS members;
- minimum conditions for accredited shelter services;
- the link from risk assessment to further services; and
- adequate disciplinary steps against a non-functionary who fails to comply.

The integrated predicate also rejects a consultation record associated with a different directive-set identity and rejects a directive set omitting the s 18B(3) disciplinary safeguard.

## Lifecycle boundary correction

\`Section18BInstrumentLifecycleEstablished\` now contains only the five departmental issuance requirements, Gazette publication, prior parliamentary submission and established effective date. The seven Cabinet consultations and three additional office consultations are proved by the explicit identity-bearing consultation records, not by aggregate Boolean flags. \`laterAmendmentOrWithdrawalChecked\` is exposed separately as \`Section18BPostIssuanceAuditReviewed\`; it is an audit control, not a statutory precondition to validity. Regressions establish that statutory lifecycle compliance does not depend on the audit-only flag or duplicated aggregate consultation flags.

## Source and B1 status

Fourteen B1 candidate units for s 18B(1)–(4) were checked against Act 14/2021 s 24, GG 45824, printed folios 58–60, and the commencement proclamation. They remain snapshot navigation IDs rather than canonical Gazette IDs. See the existing B1 validation record in \`source/section-18b-joint-issuer-identity-2026-12-23.md\`.

## Verification

Exact-head full CI [run 51465165670](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51465165670) passed against code head \`ef7df248eb0f92a411348cf7ba2df06e96bb16f1\`, including pinned Lean toolchain, proof-hole/admitted-proof scan, full build and executable model inventory. The lifecycle refinement's follow-up proof repair is included in that exact-head success.

## Outstanding

U-003 remains open. The final directive instruments, actual five DG appointments and issuances, actual consultations, Gazette publication evidence, prior parliamentary submission and subsequent amendment/withdrawal history have not been established. Independent South African legal review remains outstanding. This increment closes additional Act-level semantic gaps, not the external instrument evidence gate or the whole Act.
