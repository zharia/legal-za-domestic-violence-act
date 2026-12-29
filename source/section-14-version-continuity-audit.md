> **Binding scope correction — 29 December 2026:** This is a DVA text/source collation record. Any commencement date or interval below that depends on a proclamation or other non-amending instrument is superseded and must be treated as unresolved under `docs/DVA_SCOPE_MANDATE.md`. The permitted Act/amending-Act text operation remains in scope; external instruments and dates are not used. See `source/dva-provision-version-interval-register.md` for the controlling text-version treatment.

# DVA section 14 — legal representation: version-continuity audit

**Review date:** 20 December 2026  
**Checklist:** A1/A2 (principal Act source reconstruction); F traceability  
**DVA anchor:** section 14, “Legal representation”  
**Status:** bounded source-lineage increment complete; Act-wide reconstruction remains open.

## Operative text and commencement

Section 14 provides:

> Any party to proceedings in terms of this Act may be represented by a legal representative.

Primary enactment: Domestic Violence Act 116 of 1998, Government Gazette 19537, 2 December 1998, section 14. Official government copy: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf . The principal Act commenced on 15 December 1999 under Proclamation R.97, GG 20469.

The provision is permissive in form and applies to **any party** to proceedings under the Act. It confers the ability to be represented; it does not require a party to appoint or retain a legal representative, nor does this sentence itself establish a right to publicly funded representation.

## Amendment-lineage check

The repository's identified amending-instrument corpus was checked against its provision-level DVA targets:

| Instrument | DVA amendment target(s) identified in the source record | Section 14 result |
|---|---|---|
| Judicial Matters Second Amendment Act 55 of 2003, s 19 | DVA s 5(1A) | No amendment to s 14 identified. |
| Jurisdiction of Regional Courts Amendment Act 31 of 2008, Schedule 1 item 1 | DVA s 1 definition of “court” | No amendment to s 14 identified. |
| Independent Police Investigative Directorate Act 1 of 2011, Schedule 1 item 1 | DVA s 18(4) and s 18(5)(c)–(d) | No amendment to s 14 identified. |
| Domestic Violence Amendment Act 14 of 2021, ss 2–27 | DVA ss 1–13, 15–20, 18A–18B and 19A, plus consequential Schedule amendments | Section 14 is not a target; the Act 14 provision map deliberately records its omission. |
| Judicial Matters Amendment Act 15 of 2023, s 19 | DVA s 17(1)(d) | No amendment to s 14 identified. |

On the evidence in these enacted amendment instruments and the repository's source audits, section 14 has no identified substitution, insertion or repeal. Its version interval is therefore recorded as **15 December 1999 to the present review date**, subject to completion of the wider A1/A2 primary-source corpus audit. This is a bounded continuity finding, not a claim that every possible source or transitional consequence has received independent legal review.

## Model and traceability disposition

- `DomesticViolence/ProceedingsAndCosts.lean` defines `Section14RepresentationFacts` with the party-to-proceedings condition and `Section14RepresentationEntitlement` as that condition.
- `DomesticViolence/Verification.lean` contains a positive party regression and a negative non-party regression. The latter proves that a person who is not a party does not satisfy `Section14RepresentationEntitlement`.
- The model correctly avoids converting “may be represented” into a duty to retain counsel. The statutory predicate's party boundary is therefore covered by both positive and negative examples. Independent legal review remains outstanding.
- No Lean code or tests were changed in this source-lineage increment.

## Sources

- Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, s 14; commencement Proclamation R.97, GG 20469, 13 September 1999.
- Act 55 of 2003, s 19; source audit: `act55-2003-and-act1-2011-dva-amendment-audit.md`.
- Act 31 of 2008, Schedule 1 item 1; source audit: `act31-2008-dva-court-definition-audit.md`.
- Act 1 of 2011, Schedule 1 item 1; source audit: `act55-2003-and-act1-2011-dva-amendment-audit.md`.
- Act 14 of 2021, ss 2–28 and Schedule; provision map: `act14-2021-provision-amendment-map.md`.
- Act 15 of 2023, s 19; source audit: `judicial-matters-amendment-act-15-2023-domestic-violence.md`.

**Disposition:** this closes only the bounded section 14 amendment-lineage and model-alignment inspection. A1/A2 remain open for the complete Act redline, historical version model, full transitional/savings analysis, Gazette discrepancy resolution and independent legal review.
