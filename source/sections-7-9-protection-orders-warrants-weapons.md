# Sections 7–9 — protection-order terms, warrants and weapons

**Primary source:** Domestic Violence Act 116 of 1998, sections 7–9, as substituted/inserted by Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Official consolidated text:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

## Section 7 — terms and ancillary relief

The model enumerates the statutory prohibition classes; conditions the shared-residence entry prohibition on the complainant's best interests; constrains additional conditions by reasonable necessity for safety, health or wellbeing; and limits rent/mortgage obligations to the shared-residence prohibition with regard to both parties' financial needs/resources. Emergency monetary relief preserves the financial-needs consideration and its civil-judgment effect.

The section 7(4A) substance-abuse enquiry route includes the initial evidentiary/probability gateway and specified appearance date/time, failure-to-appear warrant on prosecutor request, and the consequences of warrant execution under section 35 of the Prevention and Treatment of Substance Abuse Act. Address confidentiality preserves the default omission rule, safety directions and the stronger child-address prohibition pending a children's court inquiry. Child-contact orders require a best-interests basis. The model records that other available legal remedies alone cannot justify refusal and represents the limited-period duty where a matter should be pursued under other law in the interests of justice.

## Section 8 — arrest warrants and breach response

The court's warrant-authorisation and conditional-suspension duty is represented separately from warrant duration and replacement-warrant conditions. The SAPS breach-response model requires consideration of all four statutory risk factors. A single `Section8HarmAssessmentOutcome` selects either the reasonable-grounds-to-suspect-harm outcome, requiring immediate arrest, or the insufficient-grounds outcome, requiring the prescribed written notice and immediate handoff/duplicate-original forwarding. The two branches are not independent Boolean propositions. The complainant's right to lay a simultaneous criminal charge and explanation of how to do so remain conditional on applicability under s 8(6).

## Section 9 — weapon seizure and firearm review

The mandatory seizure threshold preserves the two independent evidentiary grounds: threats/intention to kill or injure; or possession not in the best interests because of mental state/condition, inclination to violence or intoxicating liquor/drug use. The employment-possession requirement does not defeat the statutory seizure order.

Custody is split between firearms/arms and other weapons. Firearms remain in SAPS custody and the evidence record is sent for Firearms Control Act section 102 consideration and to the National Commissioner. Other weapons receive a distinctive mark and court-determined custody period; return requires court order. Forfeiture is modelled as a discretion, not a mandatory consequence, and is limited to the three independent statutory grounds: below-threshold value, no return order within 12 months, or safety interests. On final order, clerk notification and station-commander's firearm authorisation/fitness determinations are represented.

## Limitations

The section 7(4A) external Prevention of and Treatment for Substance Abuse Act process is only partially interfaced. The Firearms Control Act section 102 process is represented at the required decision/notification boundary, not formalised in full. The model does not complete every weapon valuation/custody scenario, service form, firearm-fitness appeal or the broader sections 10 onward. All open-textured findings remain explicit inputs. This increment is not independent legal review.

Regression examples are in `DomesticViolence/Verification.lean`; exact-code CI is pending.
