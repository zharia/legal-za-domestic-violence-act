# Sections 10–16 — variation, proceedings, service, costs and review

**Primary source:** Domestic Violence Act 116 of 1998, sections 10–16, as amended by Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Official consolidated text:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

## Section-by-section disposition

- **s 10:** either party's written-notice application to vary/set aside; opposition within ten days with grounds/facts; material change, a court-attributed GoodCauseAssessment, proper service and free/voluntary complainant application; clerk notification after variation/set-aside. This supplements the earlier generic variation model.
- **s 11:** attendance restricted to statutory participant classes, support-person cap of three per party and court-permitted attendees, subject to interests-of-justice exclusion; identity-publication prohibition; discretionary publication restrictions subject to the bona fide non-identifying law-report exception.
- **s 12:** jurisdictional bases (complainant residence/study/business/employment, respondent equivalents, or cause of action) and Republic-wide enforceability remain in the existing model.
- **s 13:** immediate prescribed service by clerk, sheriff or peace officer at residence/business/employment/study; special personal hand-service rules where parties share residence; court-authorised alternative service where prescribed service cannot be effected.
- **s 14:** party entitlement to legal representation is modelled as an entitlement, not a mandatory obligation to retain counsel.
- **s 15:** discretionary costs for frivolous/vexatious/unreasonable conduct; the three alternative conclusions are now represented by a court-attributed `Section15ConductAssessment`, separate from evidence provenance. Mandatory respondent costs categories remain a distinct duty when a final protection order issues.
- **s 16:** appeal/review is an explicit external interface to the Magistrates' Courts Act and, where proceedings are before a superior court, the Superior Courts Act.

## Limitations

The external Magistrates' Courts Act and Superior Courts Act procedures are not independently formalised here. Service form schemas, substituted-service procedural details, detailed closed-hearing administration, costs quantification and the full section 10 hearing process remain open. The section 15 categories follow the literal cross-references in the current consolidated text and are deliberately named by reference rather than reinterpreted.

Regression examples are in `DomesticViolence/Verification.lean`. Section 15 now has positive tests for each independent conduct category, a wrong-decision-maker negative case and a test ensuring evidence-record sufficiency is not added as a statutory element. Exact-code CI is pending.


## Section 13(2) — financial assistance for service fees

The regulatory scheme must cover both complainants and respondents who lack means in respect of fees for services under the Act. The Lean model now separates (i) scheme-level coverage of both beneficiary classes from (ii) the operative trigger for State bearing of an individual service fee. The trigger is the conjunction of an Act service and the beneficiary's lack of means. It deliberately does not prescribe a monetary threshold or a particular means-assessment procedure. Positive and negative regressions are in `DomesticViolence/Verification.lean`. Exact-head CI pending.
