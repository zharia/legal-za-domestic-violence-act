# DVA section 1 disability — Act-only predicate and operative consumers

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “disability”, inserted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed pp. 6 and 8. Effective 14 April 2023 under Proclamation R.117 of 2023. Exact Gazette wording and transcription comparison: source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md.

## Exact semantic requirements

The enacted definition is a **moderate to severe limitation** of a person's ability to function or perform daily activities **as a result of** an impairment in one of six domains: physical, sensory, communication, intellectual, mental or psychological.

These are cumulative conditions:
1. the limitation is moderate or severe;
2. there is a limitation of ability to function or perform daily activities; and
3. that limitation results from one of the listed impairment domains.

The six impairment domains are alternatives. The definition does not require an additional external barrier test or a diagnosis under another statute.

## Act-only correction

The earlier DVAActOnly/Definitions.lean predicate checked only the functional/daily-activity limitation and did not require moderate-to-severe limitation or an explicit causal link from impairment. That was incomplete against the enacted definition.

Corrected the DVA-only model:
- DVASection1DisabilitySeverity now includes mild, moderate and severe;
- the evidence field is named limitationSeverity, making clear that the statutory threshold concerns the limitation;
- DVASection1DisabilityQualifies requires moderate OR severe limitation, actual functional/daily-activity limitation, and the impairment-to-limitation causal link;
- projection theorems expose all three cumulative requirements;
- negative regressions reject mild limitation and a missing causal link, alongside the existing no-limitation regression.

Updated all DVA-only consumer fixtures in caregiver qualification, s 2A reporting and s 7(4) emergency-maintenance relief to provide the causal evidence. The external Older Persons Act qualification remains opaque and is not used as a substitute for the DVA disability test.

## Operative consumers

The current Act-only consumers are:
- **Section 1 care giver:** the care recipient may be a child, person with a disability or older person; the disability branch uses the corrected DVA predicate.
- **Section 2A:** the protected-person evidence may be a person with a disability; the corrected predicate is required for that branch. No separate s 2B disability branch is counted from the current DVA-only code search.
- **Section 7(4):** the emergency-maintenance beneficiary may be a person with a disability; the beneficiary class and same-beneficiary evidence are joined to the corrected DVA predicate.
- **Section 19(1)(c):** the legal-aid recipient class includes a person with a disability. Added a DVA-only candidate-recipient link that binds the recipient identity and requires the corrected disability predicate. This is a regulation-making subject, not an individual legal-aid entitlement.

The older DomesticViolence/Offences.lean legal-aid implementation is legacy mixed-scope code and is not counted as the Act-only consumer. The new s 19 link is in DVAActOnly/Section19Regulations.lean.

## Verification

The predicate correction and all DVA-only fixture updates passed exact-head full CI [52415929348](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52415929348) at code head 07eecc215c88e7f134400919cb6dbd83979df25a.

The s 19(1)(c) candidate-recipient identity link is integrated at code head 3838b72df5b1fe28d034c291f50454d7f00a35b2; exact-head full CI [52416160215](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52416160215) is running. This increment is not yet accepted.


## Superseding A5 occurrence reconciliation — U-346 — 2 January 2027

The earlier statement that “No separate s 2B disability branch is counted” means there is no dedicated disability-only field in the s 2B model. It does **not** mean s 2B has no disability consumer. U-346's eight-occurrence audit confirms that the generic `DVASection2BProtectedPersonEvidenceLinked` path binds the protected-person identity and consumes `DVASection1ProtectedPersonFactsQualifies`; its `.personWithDisability` branch delegates to `DVASection1DisabilityQualifies`. This is an operative disability consumer.

The two s 18B occurrences are class-level minimum directive topics: service provision under s 18B(2)(a) and functionary treatment under s 18B(2)(b). They require directive content for the child/person-with-disability/older-person classes; they do not require an individual disability assessment.

The complete eight-occurrence classification, including s 1 care giver, the definition parent, s 7(4), s 2A, s 2B, s 18B(2)(a)–(b) and s 19(1)(c), is recorded in `source/a5-u346-disability-eight-occurrence-a5-closure-2027-01-02.md`. U-346 accepts the bounded A5 “disability” term at 30/52; global source/effective-interval and independent legal-review gates remain separate. Full-repository code-head CI [53318526296](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53318526296) passed.
