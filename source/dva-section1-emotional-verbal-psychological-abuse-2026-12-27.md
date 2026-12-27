# DVA section 1 emotional, verbal and psychological abuse — 27 December 2026

## Statutory core

The DVA definition requires conduct that is degrading, manipulating, threatening, offensive, intimidating or humiliating and that causes mental or psychological harm. These are the principal statutory conditions. The model does not require one of the listed illustrations to be present.

## Inclusive illustrations

The DVA introduces the examples with inclusive wording. DVAActOnly/EmotionalVerbalPsychologicalAbuse.lean models eight examples, each with its own attached conditions:

1. insults, ridicule or name-calling;
2. threats to cause emotional pain;
3. obsessive possessiveness or jealousy constituting a serious invasion of privacy, liberty, integrity or security;
4. wilful damage or destruction of property in the complainant's close vicinity;
5. harm or threat of harm to an animal whose welfare affects the complainant;
6. non-consensual disclosure or threatened disclosure of private information, including sexual orientation or other private information;
7. threats against another person or their property concerning death, injury or damage; and
8. threats of suicide or self-harm.

The illustration predicate binds the subject to the same complainant identity. Where an example requires an additional condition (serious invasion, close vicinity, animal-welfare effect, non-consent, or specified threat), that condition is attached to the relevant constructor rather than applied indiscriminately to all examples.

## Formalisation

DVASection1EmotionalAbuseQualifies requires mental or psychological harm and permits the illustration field to be absent. If an illustration is supplied, it must satisfy the corresponding example and concern the same complainant. The six conduct kinds and eight inclusive illustrations are separately inventoried and exposed in the executable output.

## Regressions

Fixtures cover the no-illustration route, absence of mental/psychological harm, complainant identity mismatch, all eight illustrations and the conditions specific to possessiveness/jealousy, property vicinity, animal welfare, private-information disclosure and threats against others.

## Scope boundary

No external mental-health diagnosis, criminal offence, clinical threshold, regulation or case-law test is imported. The DVA's own terms are represented as stated.

## Verification

The module, core import and executable inventory are under exact-head CI. No acceptance is claimed until the full DVA-only build and inventory pass.
