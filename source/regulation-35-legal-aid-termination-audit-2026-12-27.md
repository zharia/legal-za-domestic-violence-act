# Regulation 35 — incorporated Legal Aid termination pathways

Date: 27 December 2026

## Source and scope

DVA Regulation 35 applies the Legal Aid South Africa Act and its regulations insofar as relevant to the persons and proceedings it identifies. The incorporated termination rules audited here are Legal Aid South Africa Regulations 32(3) and 33, made under the Legal Aid South Africa Act 39 of 2014. The primary publication is Government Gazette 41005, Government Notice R.745, 26 July 2017, especially printed pages 20–21. The official Gazette is available from the South African Government and the Department of Justice.

Regulation 33(1) permits (it does not compel) termination on account of recipient conduct and gives a non-exhaustive list: loss of means-test qualification; failure to appear timeously without good reason where a warrant has issued; unreasonable refusal of settlement; untimely compliance with a contribution order; unreasonable termination of the instructed practitioner's mandate without good reason; and conduct making it impossible for the practitioner to carry out the mandate. Regulation 32(3) separately permits termination for failure to pay a contribution. Regulation 33(3) addresses practitioner withdrawal/mandate termination and gives non-exhaustive reasons. Regulation 33(4) permits replacement where the recipient continues to comply. Regulation 33(2) permits a further practitioner after recipient-level termination following consideration of the case facts. Regulation 33(5) includes policy, resource and recipient-just-cause circumstances; subregulation (6) imposes the no-prejudice safeguard for policy/resource termination. Regulation 33(7) mandates withdrawal in a civil legal-aid case when one or more of its four specified grounds arises.

## Formalisation increment

The prior `Regulation35LegalAidTerminationAssessment` represented only three of the six enumerated Regulation 33(1) recipient-conduct examples. It also represented practitioner mandate termination with a generic recorded-reason Boolean, but no typed reason category, and did not distinguish the further-practitioner route after recipient-level termination under Regulation 33(2) from the replacement route under subregulation (4).

The model now adds:
- the missing Regulation 33(1)(d)–(f) conduct indicators: contribution default, unreasonable mandate termination, and making practitioner performance impossible;
- an open additional recipient-conduct ground, preserving the non-exhaustive wording;
- the recipient's just-cause route under Regulation 33(5)(c);
- typed practitioner-exit reason categories for the examples in Regulation 33(3), plus an open additional specified reason;
- an explicit link requiring a practitioner-exit reason where the mandate is withdrawn/terminated, and absence of such a reason when no practitioner-exit event is recorded; and
- a distinct further-practitioner appointment route after recipient-level termination, requiring consideration of the facts of the case.

The existing replacement-practitioner route under Regulation 33(4) remains distinct and continues to require that the recipient complies with the Regulations. The four mandatory civil withdrawal grounds remain mandatory; the Regulation 33(1) recipient-conduct grounds remain discretionary and do not force termination merely by being present.

## Regressions

Added regressions that:
- accept the newly represented Regulation 33(1)(d)–(f) and open-ended conduct grounds without converting them into mandatory termination;
- reject practitioner mandate termination with no typed reason;
- accept a typed ill-health/impossibility reason; and
- reject appointment of a further practitioner after recipient-level termination where consideration of the case facts is absent.

## Boundaries

The model does not decide whether conduct in a real case legally justifies termination, whether a practitioner-exit reason is factually true, or whether a discretionary power was exercised lawfully and fairly. It records the statutory grounds and procedural relationships while leaving factual assessment and legal review external. It does not collapse the separate subregulation (2) and (4) appointment routes.

## Verification

Implementation commits:
- semantics: `9c212a65f895cfa4eb87a93ac795e8b0d77693ef`;
- regressions: `54779afc4d7997bb6929924ce83268d46265df60`.

The semantics commit's exact-head workflow was queued when this audit was written. Acceptance remains pending until full Lean build, proof-hole checks and executable model inventory pass on the exact verification head. Earlier CI failures caused by incomplete Regulation 36 and Regulation 35 positive fixtures are retained in Actions history and are not counted as acceptance.
