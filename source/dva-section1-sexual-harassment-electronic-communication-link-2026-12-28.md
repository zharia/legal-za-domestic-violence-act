# Section 1 sexual harassment — electronic communication disclosure link

**Date:** 28 December 2026  
**Scope:** DVA Act 116 of 1998, section 1(1), definitions of “sexual harassment” and “electronic communication”, read with the section 1 definition “disclose by means of an electronic communications service”. The amending source is Act 14 of 2021, section 2, which substituted section 1.

## Statutory consumer

The DVA sexual-harassment definition's paragraph (b) includes unwelcome behaviour, suggestions, gestures, remarks, communications sent or delivered, or **electronic communications disclosed to the complainant**, where the stated content nature and effect conditions are met.

The DVA's separate “electronic communication” definition requires electronic representations of information in any form, including without limitation the listed forms, **that are disclosed by means of an electronic communications service**. The three-route section 1 disclosure predicate therefore applies to the electronic-communication branch; it must not be silently replaced with a free-standing Boolean that an electronic communication was disclosed.

## Lean integration

`DVAActOnly/SexualHarassment.lean` now imports the active DVA-only `ElectronicCommunication` module. `DVASection1SexualHarassmentFacts` carries optional typed `DVASection1ElectronicCommunicationFacts` evidence and a separate fact that the electronic communication was disclosed to the complainant.

When the selected paragraph (b) conduct kind is `.electronicCommunicationDisclosed`, the qualifying predicate requires:
- a typed electronic-communication record;
- the full section 1 electronic-communication predicate, including the qualifying DVA disclosure/service route; and
- the distinct recipient fact that the electronic communication was disclosed to the complainant.

For all other conduct kinds, this additional electronic branch is not imposed. Ordinary communications sent or delivered are not forced through the electronic-communication predicate.

## Regression coverage

A positive regression accepts a qualifying electronic communication sent to the complainant with the distinct recipient fact. Negative regressions reject (1) an electronic-disclosure conduct kind with no typed electronic-communication record and (2) a qualifying electronic-communication record without the fact that it was disclosed to the complainant.

## Boundary and remaining work

This link does not import external communications legislation or add requirements to ordinary communication routes. It does not authenticate the communication or establish real-world delivery. The section 1 electronic-disclosure definition's other DVA consumers remain subject to the active A5 inventory. The section 5B(6)(a) removal/disabling order still needs a separate typed join to the same communication and the provider whose service was used to host or disclose it; that open item is tracked in `source/section-1-electronic-disclosure-section-5b-infrastructure-link-2026-12-25.md`.

**Verification:** exact-head full CI passed in [run 52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723) at code head `bb90ecd9e38f8d732d7359100ef5c97feb1be212`. The run includes the typed paragraph (b) evidence gate, the mechanism-specific scope correction, corrected existing theorem projections, the sexual-harassment evidence projection theorem, and the core-level theorem. The full Lean build and executable model inventory passed.


## A5 remaining consumer composition — accepted 29 December 2026

The section 1 textual-use inventory finds no operative textual hit for “sexual harassment” outside s 1. The typed paragraph (b) electronic-disclosure route composes with the s 1 domestic-violence umbrella and the typed electronic-communication definition. The latter's DVA infrastructure consumers now include the identity-bound s 5B(6)(a) host-removal target (same communication, host provider and hosting service); exact-head full CI [52419802794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52419802794) passed. The remaining sexual-harassment forms flow through the section 1 domestic-violence umbrella into s 4 complainant qualification, s 5(2) prima-facie respondent evidence and s 6 final-order respondent evidence; the downstream section 4/s 5/s 6 consumer build passed [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685). Paragraph (b) typed evidence exact-head CI [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723) passed. **Accepted bounded A5 consumer composition.** No further direct statutory textual use outside s 1 was identified.
