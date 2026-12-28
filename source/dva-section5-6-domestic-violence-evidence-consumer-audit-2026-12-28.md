# DVA sections 5 and 6 — typed domestic-violence evidence consumers

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, sections 5 and 6, and their use of the section 1 respondent and domestic-violence definitions.

## Section 5(1): application consideration

The court must consider an application under section 4(1)(b) as soon as reasonably possible after receipt. `DVASection5ApplicationConsiderationFacts` models the receipt-to-prompt-consideration duty. The court's separate discretion to consider additional evidence as it deems fit is not converted into a mandatory evidence requirement.

## Section 5(2): interim protection order

The interim-order duty predicate requires:
- an application submitted under section 4(1)(b);
- the application complainant and respondent identities to match the linked section 1 evidence;
- a qualifying DVA respondent and domestic-violence evidence link;
- the court's prima facie-evidence satisfaction;
- the complainant suffering or potentially suffering harm as a result; and
- immediate necessity to protect against that harm.

The compliance predicate requires the interim order to issue whenever those statutory conditions apply. Respondent notice is recorded separately but is not a condition of the section 5(2) duty. Positive duty examples with notice absent and with notice given demonstrate that the threshold is independent of notice, consistent with the section's express notwithstanding clause.

## Section 6: final protection order routes

The typed final-order model distinguishes:
- **s 6(1):** respondent absent after the section 5(3) return-date route; proper service and prima facie domestic-violence evidence in the application;
- **s 6(1A):** respondent absent after the section 5(4) route; proper service, consideration of the section 5(1) evidence and further affidavits/oral evidence as directed, and a finding on a balance of probabilities;
- **s 6(4):** respondent appears and opposes; hearing completed, the relevant evidence considered, and a finding on a balance of probabilities.

Every route binds the application complainant and respondent to the same DVA section 1 respondent/domestic-violence evidence link. The final-order compliance predicate requires the order to issue whenever the route-specific statutory conditions apply.

## Coercive behaviour consumer

The section 1 coercive-behaviour form is carried through the typed domestic-violence umbrella and the respondent-evidence link into both the section 5 interim threshold and section 6 final-order routes. The fixture exercises the statutory alternative of compelling the complainant to abstain from an act they have a lawful right to do. The second statutory alternative remains represented in the underlying coercive-behaviour module.

## Formalisation boundary and remaining section 6 work

No external statute, regulation, prescribed form or policy is imported. The model does not infer content from any external statute named by the DVA.

Both section 6(2)(c) branches are now represented separately: where the respondent appears and opposes and there is no dispute of fact, the paper-decision route is recorded as permitted; where a dispute of fact exists and an interim order is in force, compliance requires extension of that interim order. Every possible condition attached to a final protection order remains a separate section-level gap; it does not alter the section 5/6 domestic-violence evidence links described here.

**Verification:** the section 5/6 module, core integration, coercive/controlling behaviour fixtures and respondent-notice independence regressions passed exact-head full CI [52283983668](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52283983668) and [52284194195](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284194195). The section 6(2)(c)(ii) dispute-of-fact extension module and core projection also passed exact-head full CI [52284273552](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284273552) and [52284296452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284296452), including the executable model inventory.

## Controlling behaviour consumer

The same s 5(2) interim-order evidence link has a separate controlling-behaviour fixture. It exercises the DVA section 1 controlling-behaviour gateway (behaviour towards the complainant producing a dependence effect), rather than treating the four statutory “includes” illustrations as a closed list. This confirms that both coercive behaviour and controlling behaviour enter the s 5/s 6 order thresholds through the common DVA domestic-violence umbrella.

The additional no-dispute paper-decision route in s 6(2)(c)(i), together with its core projection, passed exact-head full CI [run 52284590587](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284590587) and [run 52284613541](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284613541), including the executable model inventory.

## Sections 6(2A) and 6(2B): return-date non-attendance

The two return-date routes are kept distinct:
- **s 6(2A), return date under s 5(3):** where the respondent appears but the complainant does not, or both are absent, the court must extend the interim order and return date. The clerk must notify the complainant; where both are absent, the respondent must also be notified. Prescribed form and manner remain opaque statutory facts. The court's permission to discharge the interim order if the complainant is absent on the extended date is represented separately.
- **s 6(2B), return date under s 5(4):** after due consideration of s 5(1) evidence, the court may either set a new return date for oral evidence or discharge the matter. If a new date is set, the clerk must notify both parties in the prescribed form and manner.

The model includes separate route and decision constructors, with positive and negative regressions for mandatory extension, party-specific notification, prescribed manner, prior evidence consideration and discharge/return-date alternatives. It does not import prescribed forms or external procedural rules.

The section 6(2A) and 6(2B) return-date no-show module, party-specific notice rules, and core projection for both-absent notification passed exact-head full CI [run 52284884572](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284884572) and [run 52284950448](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52284950448), including the executable model inventory.

## Section 6(3)(b): cross-examination restriction

The DVA-only predicate records the s 6(3)(b) conditions without importing the content of the external Magistrates' Courts Act provisions in s 6(3)(a):
- the external s 51A/s 51C applicability condition is retained as an opaque cross-reference fact; the s 6(3)(b) route applies only where those provisions do not apply;
- the respondent is not represented by a legal representative;
- the court considers the restriction to be in the interests of justice; and
- the initiative is the court's own accord, the complainant's request, or a request by a witness whose DVA domestic relationship with the respondent is established.

If the court orders the restriction, the respondent may not cross-examine the complainant or witness directly, must put questions to the court, and the court must repeat the question accurately. The model has positive/negative regressions for own-accord, complainant-request and domestic-relationship-witness routes, representation, external-section applicability and the ordered restrictions.

The s 6(3)(b) cross-examination restriction module, domestic-relationship witness regressions and core projection passed exact-head full CI [run 52285156474](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52285156474) and [run 52285211387](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52285211387), including the executable model inventory.

## Sections 6(5)–(7): service, forwarding, repository capture and effect

The new section 6 service/effect predicates record:
- **s 6(5):** the original final order served on the respondent within 48 hours or as soon as reasonably possible; certified copy and original s 8(1)(a) warrant served on the complainant; service by the clerk, sheriff or peace officer identified by the court, in the prescribed manner.
- **s 6(6)(a):** the clerk immediately forwards certified copies of the order and warrant, in the prescribed manner, to the police station chosen by the complainant. The chosen station identity is bound to the destination station identity.
- **s 6(6)(b):** the clerk captures the final order, s 8(1)(a) warrant, return of service of the original order on the respondent, and return of service of the copy and warrant on the complainant, on the DVA section 1 integrated electronic repository. The repository record is typed with the DVA's section 1 repository definition and its section 6A-establishment condition; the latter remains an explicit internal DVA cross-reference placeholder pending the separate section 6A formalisation.
- **s 6(7):** subject to the internal DVA references to s 5C(3)(c) and s 7(7)(b), the order's effective time is the service time when its existence and content are served on the respondent; it remains in force until set aside; noting an appeal does not automatically suspend execution.

The prescribed manner, repository identity and internal DVA cross-reference conditions remain opaque facts. No external statutory contents are imported.
