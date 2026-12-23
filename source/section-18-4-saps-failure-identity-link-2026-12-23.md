# Section 18(4) — same-member and same-failure linkage for SAPS referral and discipline

**Date:** 23 December 2026  
**Provision:** DVA s 18(4)(a)–(b).  
**Primary sources:** DVA 116/1998 as amended; Act 1 of 2011, Schedule 1 item 1(a), effective 1 April 2012; Act 14 of 2021 s 23(b), GG 45824, effective 14 April 2023.

## Statutory operation

Section 18(4)(a) provides that a failure by a SAPS member to comply with an obligation imposed by the Act or the national instructions under s 18(3) constitutes misconduct. The Secretariat must be informed immediately of any such failure reported to SAPS.

Section 18(4)(b) requires SAPS, unless the Secretariat directs otherwise in a specific case, to institute disciplinary proceedings against a member who allegedly failed to comply with an obligation referred to in paragraph (a).

These are related but distinct conditions:
- the misconduct classification and immediate Secretariat notification concern an actual failure within one of the two statutory source classes, when reported to SAPS;
- the disciplinary duty is triggered by an allegation that the member failed to comply with an Act obligation or national instruction. It does not require that the alleged failure already be proved; the Secretariat's specific direction otherwise remains an exception.

## Lean refinement

`Section18SAPSNonComplianceFacts` now distinguishes:
- actual failure of an Act obligation;
- actual failure of a national instruction;
- allegation of failure of an Act obligation; and
- allegation of failure of a national instruction.

This corrects an over-broad generic allegation flag: an unrelated allegation must not trigger the s 18(4)(b) duty. `Section18SAPSNonComplianceCompliant` now requires the alleged failure to fall within one of the two classes incorporated from paragraph (a).

`Section18SAPSFailureIdentityLink` binds the same SAPS member and failure record across:
- the failure reported to SAPS and the Secretariat referral; and
- the alleged failure and resulting disciplinary process.

The model does not require that every actual failure is reported, does not remove the Secretariat's power to direct otherwise, and does not conflate an allegation with proof of the underlying breach.

## Regression coverage

`Verification.lean` includes:
- a positive case where the same member and failure identity are preserved through referral and disciplinary processing;
- rejection of a substituted member on the Secretariat referral;
- rejection of a substituted failure in the disciplinary process;
- the existing immediate-notification condition for a reported actual failure; and
- the existing disciplinary exception where the Secretariat directs otherwise.

## Verification

Exact-head CI for the first identity-link implementation passed [run 51446969642](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51446969642) against code head `84f021175ad86632cadaaa78800e096f47a093fa`. The subsequent refinement that narrows the disciplinary trigger to alleged Act/national-instruction breaches is undergoing exact-head CI; do not treat the earlier run as verification of that refinement.

## Limits

This is a bounded identity and trigger refinement. It does not model the internal SAPS disciplinary procedure, the Secretariat's decision-making standards, or the content of any national instruction. It does not close all of s 18 or the whole Act.
