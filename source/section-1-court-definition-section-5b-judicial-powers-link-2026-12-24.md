# Section 1 “court” definition consumed by section 5B(1) judicial powers

**Date:** 24 December 2026  
**Status:** Narrow A5 definition-use increment; source wording and commencement established.  
**Checklist:** A5 — defined-term use reconciliation.  
**Statutory anchors:** DVA s 1(1), “court”; s 5B(1)(a)–(b).

## Governing source and version

Section 5B was inserted by s 10 of the Domestic Violence Amendment Act 14 of 2021, Government Gazette 45824, 28 January 2022, printed pp. 32–38. The section 5A–5C Gazette page-image collation records inspection of the relevant printed pages, including pp. 32, 34, 36 and 38, and the current transcription's inserted section text. Proclamation R.117 of 2023, Government Gazette 48419, commenced Act 14 of 2021 on 14 April 2023, except s 6A; s 5B is therefore operative from 14 April 2023.

The s 1 definition of “court” is a magistrates’ court for a district contemplated in the Magistrates’ Courts Act, 1944. The operative s 5B(1) gateway is an application under s 4 and necessity to determine whether an electronic communication used to commit domestic violence was disclosed by the respondent. The court may then adjourn proceedings under paragraph (a), and may issue the prescribed provider direction under paragraph (b). The provider-direction route additionally retains the separate belief that the provider can furnish the particulars.

Primary source locators:
- Act 14 of 2021, s 10, GG 45824, printed pp. 32–38: https://www.justice.gov.za/legislation/acts/2021-014.pdf
- Proclamation R.117 of 2023, GG 48419: https://www.gov.za/documents/proclamations/proclamation-r117-commencement-domestic-violence-amendment-act-14-2021-14-apr-2023
- Working consolidated transcription: `source/domestic-violence-act-116-of-1998.md`, s 1 and s 5B.

## Lean implementation

`DomesticViolence/InterimOrders.lean` adds:
- `Section5BCourtDefinitionLink`, joining the proceedings court, power-exercising court and qualification record by identity and requiring `IsDvaCourt`;
- `Section5BAdjournmentFacts` and `Section5BAdjournmentCourtDefinitionCompliant`, preserving the discretionary s 5B(1)(a) adjournment and activating the court qualification only when the power is exercised;
- `Section5BDirectionCourtLinkedPermitted`, composing the existing s 5B(1)(b) direction gateway with the same qualified-court link.

The existing provider-definition link remains separate: provider qualification is not substituted for the judicial court qualification. The existing direction gateway continues to require the provider-belief condition independently. The adjournment and direction routes are not conflated.

Identity values are opaque correlation tokens. They do not authenticate a real-world court, establish territorial jurisdiction, or prove the underlying facts or judicial assessment.

## Regressions

`DomesticViolence/Verification.lean` adds:
- positive same-court qualified adjournment;
- rejection of a non-Magistrates’ Court;
- rejection of proceedings/decision-maker identity mismatch;
- no-adjournment boundary, under which court qualification is not activated by a merely pending application;
- positive provider-direction route with a qualified court;
- rejection of the direction route with a non-qualifying court.

The provider's statutory qualification and the court's belief that it can furnish particulars remain separate, independently represented requirements.

## Limits and remaining work

This increment links only the section 1 court definition to the two judicial powers in s 5B(1). It does not close all s 5B semantics, the s 1 “court” term across the Act, A5, A1/A2 source reconstruction, A3 s 6A commencement evidence, or independent legal review. The provider-direction process, prescribed form/manner, service, response period, costs, removal order, notification and offences remain separately subject to their own semantic and source audits.

**Code commits:** model `540ed5017d711f2f2449224848260cd07b313327`; regressions `f51a21357e0d62ecd487bd337faf91e9c4717359`.  
**Exact-head CI:** [run 51629335686](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51629335686) — status to be confirmed; do not treat queued/running CI as acceptance.
