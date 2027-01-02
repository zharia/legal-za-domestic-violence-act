# U-362 — electronic communication 27-occurrence A5 disposition

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded A5 term closure  
**DVA anchor:** s 1(1), definition “electronic communication”; ss 5B, 7(1)(gA) and 15(2)(d).

## 1. Exact occurrence accounting

The secondary literal index records **27** singular exact-string hits across **26** source lines: 14 in s 1 definitions, 11 in s 5B, one in s 7(1)(gA), and one in s 15(2)(d).

| Line | Hits | DVA context | Disposition |
|---:|---:|---|---|
| 148 | 1 | s 1, “communication” definition | Express exclusion boundary: electronic communication is excluded from the separate non-electronic “communication” definition. |
| 178–179 | 2 | s 1, disclosure definition (a) | Send an electronic communication to the intended recipient or another person; recipient role is retained. |
| 181–182 | 2 | s 1, disclosure definition (b) | Store an electronic communication on the DVA-defined network with at least one view/copy/download capability. |
| 184 | 1 | s 1, disclosure definition (c) | Send or otherwise make available a link to a stored electronic communication; stored-item identity and access capability remain linked. |
| 289 | 1 | s 1, definition parent | Electronic representation of information; the open-ended “in any form” and “includes without limitation” wording is preserved. |
| 295 | 1 | s 1, identity-number definition | Origin/destination technical label refers to an electronic communication; it does not itself establish a natural-person identity. |
| 302 | 2 | s 1, electronic communications service definition | First occurrence is the conveyed subject. Second is part of the separate singular phrase “electronic communication network”; it is a lexical overlap and is not silently converted into a separate object-use or the plural defined network. |
| 393 | 1 | s 1, harassment (d) | Electronic alternative to unauthorised access to a non-electronic communication. |
| 405 | 1 | s 1, harassment (h) | Electronic communication disclosed to the complainant; the alternative causing receipt of a non-electronic communication remains distinct. |
| 415 | 1 | s 1, harassment (i) | Electronic communication disclosed to another person; the alternative making a non-electronic communication available remains distinct. |
| 445 | 1 | s 1, intimidation (d) | Electronic mode for conveying a threat or causing receipt of a threat; typed DVA electronic-communication qualification is required. |
| 1058 | 1 | s 5B(1) | Communication whose use in committing domestic violence is the subject of the court's necessity inquiry. |
| 1074 | 1 | s 5B(1)(b)(iii) | Disclosure-status information about the same electronic communication. |
| 1080 | 1 | s 5B(1)(b)(iv) | Information assisting identification of the person who disclosed the electronic communication or the relevant provider. |
| 1086 | 1 | s 5B(1)(b)(v) | Information assisting identification of the provider whose service hosted or disclosed the communication in question. |
| 1091 | 1 | s 5B(1)(b)(vi)(aa) | Provider capability to remove the communication or a link to it. |
| 1094 | 1 | s 5B(1)(b)(vi)(bb) | Provider capability to disable access to the communication or a link to it. |
| 1152 | 1 | s 5B(6)(a) | Court removal/disablement order target; same communication, provider and hosting/disclosure service identity are retained. |
| 1155 | 1 | s 5B(6)(b) | Provider's application to set aside or amend the removal/disablement order; not a new communication object. |
| 1171 | 1 | s 5B(7) | Electronic communication is the stated means of notifying the respondent after the provider furnishes information; provider, information and notification chronology remain separately bound. |
| 1221 | 1 | s 5B(9) | Tariff-compensation category referring to removal/disablement of the communication under s 5B(6)(a); this is a tariff subject, not a second removal-order trigger. |
| 1255 | 1 | s 5B(12) | “Host” definition: storing an electronic communication on the separately defined electronic communications network. |
| 1500 | 1 | s 7(1)(gA) | Electronic-disclosure alternative in a specified protection-order term; typed section 1 electronic-communication facts and same communication/order/respondent identities are required. |
| 1874 | 1 | s 15(2)(d) | Mandatory cost-head text referring to removal/disablement of electronic communication “contemplated in section 5B(7)”. Preserve the literal cross-reference; the apparent mismatch with s 5B(6)(a) remains U-076 and is not corrected by inference. |
| **Total** | **27** |  | **All 27 literal hits assigned.** |

Exact line locators, nearest subsection/paragraph paths and per-line multiplicities are recorded in `source/a5-u336-high-volume-occurrence-locator-index-2027-01-02.md`. The broader 105-hit singular/plural communication audit is in `source/a5-u345-communication-105-occurrence-audit-closure-2027-01-02.md`.

## 2. Definition and formalisation

The active predicate is `DVASection1ElectronicCommunicationQualifies` in `DVAActOnly/ElectronicCommunication.lean`. It preserves:

1. an electronic representation of information;
2. the open-ended statutory representation kinds;
3. disclosure by means of a qualifying DVA electronic communications service; and
4. equality between the communication identity and the communication identity carried by the disclosure facts.

The disclosure definition has three distinct routes: send to a person; store on a DVA-defined electronic communications network with view/copy/download capability; or send/make available a link to a stored communication. The service definition's singular “electronic communication network” wording is kept distinct from the plural defined “electronic communications network”. The external ECA qualification remains opaque; the DVA's express computer-system inclusion remains direct.

## 3. Consumer and identity crosswalk

| Consumer family | Active DVA-only model | Disposition |
|---|---|---|
| s 1 disclosure and representation | `DVAActOnly/ElectronicCommunication.lean`, `DiscloseByMeansOfElectronicCommunicationsService.lean` | Same communication identity; three disclosure routes and DVA service qualification. |
| s 1 harassment | `DVAActOnly/Harassment.lean` | Electronic and non-electronic classes remain distinct in paragraphs (d), (h) and (i); item/event identity is preserved. |
| s 1 intimidation | `DVAActOnly/Intimidation.lean` | Paragraph (d) electronic threat routes require typed electronic-communication evidence; non-electronic routes do not inherit the condition. |
| s 5B direction and particulars | `DVAActOnly/Section5BDirectedParticulars.lean` | The s 5B gateway binds complainant, respondent, communication and DVA-qualified provider. |
| s 5B hosting/removal | `DVAActOnly/Section5BHostDisclosureConsumers.lean`, `Section5BRemovalOrderLink.lean` | The same communication, hosting/disclosure provider and relevant service are joined; host and discloser provider are not presumed identical. |
| s 5B respondent notification | `DVAActOnly/Section5BProviderDuties.lean`, `Section5BServiceTiming.lean` | Typed electronic-communication facts, recipient identity and post-furnishing/48-hour chronology are preserved. |
| s 7(1)(gA) | `DVAActOnly/Section7ElectronicCommunicationOrderTerm.lean` | The electronic branch consumes the full s 1 predicate and same specified communication identity; the separate generic “make available any communication” branch remains opaque. |
| s 15(2)(d) | `DVAActOnly/Section15Costs.lean` and B1 s 15 source record | The literal cost-head reference is classified; U-076 remains an unresolved statutory cross-reference question. No unsupported removal-trigger join is inferred. |

## 4. Primary-source and version boundary

- **s 1:** Act 14 of 2021 s 2, GG 45824, printed pp. 6–10; relevant B1 records include the communication, electronic-disclosure, electronic-communication, electronic-identity-number, electronic-service, electronic-network, harassment and intimidation source reconciliations.
- **s 5B:** Act 14 of 2021 s 10, GG 45824, printed pp. 32–38; B1 record `source/b1-primary-source-reconciliation-sections-5b-and-5c-2026-12-24.md`.
- **s 7:** Act 14 of 2021 s 13, GG 45824, printed pp. 44–48; B1 record `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`.
- **s 15:** Act 14 of 2021 s 20, GG 45824, printed p. 54; B1 record `source/b1-primary-source-reconciliation-section-15-2026-12-24.md`.

Act 14/2021 s 28(1) makes the relevant commencement proclamation-dependent. The permitted source corpus does not establish all effective intervals; none is invented here. The current-text and Gazette reconciliation records are reused rather than claiming fresh page-image inspection.

## 5. Separate unresolved matters

- U-076 remains open for the literal s 15(2)(d) reference to s 5B(7). This A5 disposition preserves the enacted cross-reference and does not silently substitute s 5B(6)(a).
- External Electronic Communications Act definitions, Chapter 3 licensing/exemption tests and broadcasting-service classification remain opaque.
- The service definition's singular network phrase is not equated to the separate plural DVA-defined network.
- A5 term closure does not close source-currency/effective-interval assurance or independent qualified South African legal review.

## 6. A5 acceptance evidence

- [x] All 27 exact-string hits classified by statutory context.
- [x] The 2-hit s 1 line 302 overlap is explicitly split into conveyed-object and singular-network-phrase dispositions.
- [x] All three DVA disclosure routes retain their distinct access/identity conditions.
- [x] Harassment and intimidation consumers preserve electronic/non-electronic distinctions.
- [x] s 5B direction, provider, hosting, removal, notification and tariff consumers are mapped.
- [x] s 7(1)(gA) electronic branch is linked to the full s 1 predicate and same communication identity.
- [x] s 15(2)(d) literal cross-reference is retained under U-076.
- [x] Positive/negative model regressions and existing full Lean build evidence are identified.
- [x] Exact-head documentation-synchronised full CI [53326305708](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53326305708) passed at head `eeb7d428961274ef43ef44f4476e03a057d00f12`, including DVA-only import boundary, whitespace/proof-hole checks, full Lean build and executable model inventory.

**Accounting:** U-362 closes the bounded A5 “electronic communication” term. The accepted-term count would advance from **43/52 to 44/52**, and the remaining queue would decrease from **9/52 to 8/52**.
