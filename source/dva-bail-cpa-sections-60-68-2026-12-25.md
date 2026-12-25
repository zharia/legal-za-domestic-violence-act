# DVA-related bail interfaces — Criminal Procedure Act sections 60 and 68

**Date:** 25 December 2026  
**Status:** exact-head full CI [6694 / 51793396603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51793396603) passed for code head `fdbc79551c72abd67a69f14ae4420ea35d6f5f3f`.

## Primary source

Criminal Procedure Act 51 of 1977, consolidated Justice Department text: https://www.justice.gov.za/legislation/acts/1977-051.pdf — ss 50, 60 and 68. DVA cross-references are grounded in the project's primary-source manifest and formal Act model: ss 5, 6, 7 and 17(1)(a).

## CPA s 60 bail considerations and merits

- **Section 60(2A):** before deciding bail, if a pre-trial services report regarding desirability of release is available, the court must consider it; the court must also consider the available view of the person against whom the offence was allegedly committed regarding that person's safety. The model conditions consideration on the report/view being available, without inventing a view where none has been supplied.
- **Section 60(2B):** where release is in the interests of justice and a monetary sum is considered as a bail condition, the model requires a separate ability-to-pay inquiry. If the accused cannot pay any sum, it requires consideration of non-monetary conditions or the s 60(13)(b) guarantee route; if the accused can pay, it requires consideration of bail conditions and a sum appropriate to the circumstances.
- **Section 60(4):** the model captures the grounds on which the interests of justice do not permit release: likelihood of endangering public/victim/another person or committing a Schedule 1 offence; evading trial; influencing/intimidating witnesses or concealing/destroying evidence; undermining the criminal justice system; and, in exceptional circumstances, disturbing public order or undermining public peace/security. A bail grant is rejected if any such ground is established.
- **Section 60(5)(e)(ii) and (iii)(aa):** past-conduct disposition to offend against a person in a domestic relationship, or to commit the DVA s 17(1)(a) offence, is recorded as a permissive factor the court may take into account. These factors are not transformed into automatic bars to bail.
- **Section 60(11)(a):** the Schedule 6 merits threshold requires a reasonable opportunity to adduce evidence and evidence satisfying the court that exceptional circumstances exist which, in the interests of justice, permit release. This is separate from the Schedule 6 forum rule in s 50(6)(c).

## CPA s 68 DVA protection-order cancellation grounds

The model records two grounds on which a court may act after bail has been granted, upon information on oath:

- **Section 68(1)(cA):** contravention of a DVA s 7 prohibition, condition, obligation or order issued to protect the person against whom the offence was allegedly committed from the accused.
- **Section 68(1)(eA):** failure to disclose a DVA s 5 or s 6 protection order issued to protect that person from the accused, including whether the order remains in force.

These are grounds for judicial action, not automatic cancellation. The model does not claim that bail is cancelled merely because a ground is established.

## Identity and formalisation boundaries

The bail safety, Schedule 6, DVA risk-factor, s 60(11B) disclosure, affordability and s 68 records are linked to the same accused/respondent identity as the section 3 arrest execution. The additional s 60(7) and s 60(9) model is separately linked to that same arrest execution and accused identity. The expanded s 60(11B) record is represented in `DomesticViolence/BailDisclosure.lean`, imported into the aggregate formalisation. It separately models all four paragraph (a) disclosure categories (including the DVA, PHA and residual similar-order limbs), the counsel confirmation safeguard in paragraph (b), the trial-record exclusion/inclusion and testimony-warning consequences in paragraph (c), and the wilful offence trigger and two-year maximum imprisonment in paragraph (d). This is a newly added model; exact-head CI is running, and it is not yet a claim that every legacy consumer has migrated to the expanded type. The s 60(5)(e) DVA factors remain data for possible judicial consideration; the model does not force the court to treat them as conclusive findings.

The first-pass model does not yet formalise the full s 60(5) factor catalogue, all other s 68 cancellation grounds, or evidence objects proving the underlying s 5/s 6/s 7 orders and s 17(1)(a) conduct. Those remain source and model-integration work.
