# DVA section 1 emotional, verbal and psychological abuse — 27 December 2026

## Statutory core

The DVA definition requires conduct towards the complainant that is degrading, manipulating, threatening, offensive, intimidating or humiliating and that causes mental or psychological harm. These are the principal statutory conditions. The model does not require one of the listed illustrations to be present.

## Inclusive illustrations

The DVA introduces the examples with inclusive wording. DVAActOnly/EmotionalVerbalPsychologicalAbuse.lean models eight examples, each with its own attached conditions:

1. insults, ridicule or name-calling;
2. threats to cause emotional pain;
3. obsessive possessiveness or jealousy constituting a serious invasion of privacy, liberty, integrity or security;
4. wilful damage or destruction of property in the complainant's close vicinity;
5. harm or threat of harm to an animal whose welfare affects the complainant;
6. disclosure or threatened disclosure of private information to others, without consent, including sexual orientation or other private information;
7. threats against another person or their property concerning death, injury or damage; and
8. threats of suicide or self-harm.

The illustration predicate binds the subject to the same complainant identity. The animal illustration distinguishes a household pet from another animal while requiring that the animal's welfare affects the complainant. Where an example requires an additional condition (serious invasion, close vicinity, animal-welfare effect, non-consent, or specified threat), that condition is attached to the relevant constructor rather than applied indiscriminately to all examples.

## Formalisation

DVASection1EmotionalAbuseQualifies requires the statutory mental or psychological harm and is independent of the optional illustration field. DVASection1EmotionalAbuseIllustrationConsistent separately checks whether a supplied illustration satisfies its own qualifier and concerns the same complainant. An inconsistent annotation does not negate an otherwise qualifying instance of emotional abuse; it is an evidence-quality issue, not a substantive statutory gateway. The six conduct kinds and eight inclusive illustrations are separately inventoried and exposed in the executable output.

## Regressions

Fixtures cover the no-illustration route, absence of mental/psychological harm, complainant identity mismatch, all eight illustrations and the conditions specific to possessiveness/jealousy, property vicinity, animal welfare, private-information disclosure and threats against others.

## Scope boundary

No external mental-health diagnosis, criminal offence, clinical threshold, regulation or case-law test is imported. The DVA's own terms are represented as stated.

## Verification

The module, core import and executable inventory are under exact-head CI. No acceptance is claimed until the full DVA-only build and inventory pass.


## Qualification/evidence distinction

A first version made an optional illustration's consistency a condition of legal qualification. That was too restrictive: the DVA's list is inclusive, and a defective optional annotation must not negate conduct that otherwise satisfies the principal definition. The model now separates DVASection1EmotionalAbuseQualifies from DVASection1EmotionalAbuseIllustrationConsistent and DVASection1EmotionalAbuseEvidenceWellFormed. A regression explicitly shows that the principal predicate remains true even when the optional illustration points to a different subject; the separate consistency predicate rejects that annotation.


## Direction and animal classification refinement

DVASection1EmotionalAbuseFacts now separately requires conduct towards the complainant and mental/psychological harm. The animal illustration has an explicit two-value classification (household pet / other animal) and retains the welfare-affects-complainant condition. The optional illustration remains a non-gating evidence annotation. Exact-head CI is running after theorem projection and concrete-fixture corrections.


## Verification accepted

Exact-head full CI [52166120106](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52166120106) passed at code head `6bec4ee71f9329a111742996e63019d5f796bfa2`, including the emotional-abuse module, Act-only core and executable inventory.


## Disclosure-to-others condition

The private-information illustration now separately requires disclosure (or threatened disclosure) to others, absence of complainant consent, and private information of the stated class. The subject identity remains tied to the complainant. This preserves the DVA's distinct 'to others' and non-consent qualifiers.
