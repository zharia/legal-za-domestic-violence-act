# DVA section 8(4)–(6) — police response to alleged breach

**Date:** 28 December 2026  
**Provision:** DVA s 8(4)–(6), as amended  
**Primary source:** DVA 116 of 1998, s 8(4)–(6); Act 14 of 2021 for the current substituted section 8 context

## Statutory sequence

- **s 8(4)(a):** the complainant may hand the warrant and a prescribed-form affidavit stating that the respondent contravened a prohibition, condition, obligation or order in the protection order to a member of SAPS.
- **s 8(4)(b):** if, after taking s 8(5) into account, the member has reasonable grounds to suspect that the complainant is suffering or may suffer harm as a result of the alleged breach, the member must immediately arrest the respondent for the s 17(1)(a) offence.
- **s 8(4)(c):** if the member considers the grounds insufficient for arrest, the member must immediately hand the respondent a written prescribed-form notice containing the required particulars and calling the respondent to court on the specified date/time for the s 17(1)(a) charge. The member signs a certificate that the original was handed over and its import explained.
- **s 8(4)(d):** the member must immediately forward the duplicate original to the clerk of the court concerned. Production of that duplicate in court is prima facie proof that the original was handed to the respondent.
- **s 8(5):** the member must take into account the risk to safety, health or wellbeing or property; seriousness of the alleged breach; time since the breach; and nature and extent of prior harm in the domestic relationship to the complainant or a related person.
- **s 8(6):** whenever the warrant is handed to a member, the member must inform the complainant of the simultaneous-charge right, if applicable, and explain how to lay that charge.

## Lean implementation

Added `DVAActOnly/Section8BreachResponse.lean` and integrated it into `DomesticViolenceActCore.lean`.

### Handover and warrant continuity

The complainant's affidavit is bound to the same protection order, complainant and respondent as the warrant. The handover is to a typed SAPS member. The warrant itself is joined to the section 8(1)–(2) lifecycle: same warrant identity, same protection order, issued, and still in force.

### Section 8(5) assessment

The assessment is bound to the member, complainant and alleged contravened-term identity. It requires consideration of all four statutory factors. Both the risk subject and prior-harm subject are typed as the complainant or a DVA-defined related person.

### Arrest and notice branches

The reasonable-grounds branch requires immediate arrest of the same respondent for the opaque s 17(1)(a) offence. The insufficient-grounds branch requires immediate written notice, respondent name/address/occupation particulars, court/date/time, the s 17(1)(a) charge, the member's signed handover/explanation certificate, and immediate forwarding of the duplicate original to the qualified clerk of the same court.

If the duplicate original is produced in court, the model requires the statutory prima facie evidentiary effect. Section 8(6)'s simultaneous-charge explanation is tied to the same member and complainant.

## Scope exclusions

The meaning of "member of SAPS", prescribed forms and the s 17(1)(a) offence are opaque DVA references. No SAPS Act, criminal-procedure provision or prescribed administrative form is imported.

## Verification

Implementation commits include `53bc548e5b1f6084ab930d1567864ed79e960092`, `d35435cd161cbc116d5ebfbecbf845216e70bfdb`, `e469ddc831b05f6272d57be3e08cd19fd9102ff8`, `89a1a9b8a30c771e317e792426cea3a4fb3ab6b2`, and `7813146e117cd4f75d47577f4252fa50c9542529`. Core integration commits include `aa1995cf9cfbbf78fd9d89b1a67da951e6a3550b` and `fee10ca0f02916c1df20d6c3fcc559111963dbdd`.  
Exact-head full CI [52297023445](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52297023445) passed at code head `7813146e117cd4f75d47577f4252fa50c9542529`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary source

Domestic Violence Act 116 of 1998, s 8(4)–(6): https://www.justice.gov.za/legislation/acts/1998/act116-1998.pdf
