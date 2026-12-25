# Section 18B(2)(e) — functionary-duty components from section 2A(2)

**Date:** 25 December 2026  
**Source:** DVA s 18B(2)(e); DVA s 2A(2); `DomesticViolence/Reporting.lean`.

## Formalisation

The current Whole-Act register identifies s 2A(2) as the registered functionary-duty provision. This increment decomposes the mandatory section 2A(2) reporting route into nine education topics, each corresponding to a field in `Section2AReportFacts`:

1. reporter is a functionary;
2. information obtained in the course of duties;
3. information evaluated;
4. reasonable grounds determined;
5. report completed without delay;
6. prescribed form used;
7. reasons recorded;
8. submission in the prescribed manner; and
9. risk assessment conducted.

`Section18BFunctionaryDutySatisfiedBySection2AReport` maps each topic to the matching section 2A fact. A theorem establishes that section 2A compliance entails every enumerated mandatory component.

## Discretionary boundary

Further services under s 2A(2)(c) are discretionary. They are intentionally excluded from the mandatory-duty enumeration. The s 18B risk-assessment directive model separately preserves direct provision or referral as alternative service outcomes.

## Completeness boundary

The education inventory must cover all nine registered s 2A(2) components. This remains register-relative: the Whole-Act rule catalogue is not yet an exhaustive inventory of every functionary obligation in the Act, and the broader statutory explanation requirement remains a separate proposition.

## Regression coverage

- Positive: all nine mandatory components.
- Negative: empty coverage.
- Negative: repeated functionary-status entry substituted for other duties.
- Proof: section 2A compliance entails every enumerated duty component.

## Verification

Exact-head full CI pending.