# Section 1 respondent / third-party actor identity composition

**Date:** 25 December 2026  
**Primary provisions:** DVA s 1(1), definitions of “respondent” and “third-party actor”; s 1(2)(c)  
**Amendment/version:** Act 14 of 2021, s 2; effective 14 April 2023 under Proclamation R.117 of 2023  
**Scope:** Bounded cross-definition semantic join; not a complete A5 or B1 acceptance.

## Source rule

The respondent definition permits two attribution routes: personal commission/alleged commission, or use/alleged use of a third-party actor. The third-party actor definition separately requires outsider status relative to the complainant, a respondent connection (conspiracy, procurement or use), and commission/alleged commission or aiding/alleged aiding. Section 1(2)(c) supplies the statutory attribution rule for the respondent's use of a third party.

The existing source collation records the Gazette wording and transcription match for the inserted “related person”, “related person abuse” and “sexual harassment” definitions; the complainant/respondent/third-party source note records the respondent and s 1(2)(c) distinction. The present change composes those already modelled elements rather than reinterpreting the source.

## Identified semantic gap

The repository had separate predicates for:
- the respondent's personal-commission OR third-party-use route;
- the third-party actor's outsider, respondent-involvement and commission/aiding conditions; and
- the evidence-backed respondent domestic relationship and outsider-status identity link.

However, the two definition-level objects were not joined by a single proposition requiring the attribution's respondent and complainant to be the same parties as the respondent assessment.

## Implementation

Added `RespondentThirdPartyAttributionLink` and `RespondentThirdPartyAttributionLinked` in `DomesticViolence/Definitions.lean`.

The composite requires:
1. the existing evidence-backed respondent relationship link;
2. selection of the respondent definition's third-party-use limb;
3. equality between the attribution respondent and the assessed respondent;
4. equality between the attribution complainant and the respondent relationship's complainant; and
5. the existing outsider-linked attribution, preserving all three respondent-involvement alternatives and both actor-conduct alternatives.

Added extraction theorems and adversarial regressions showing that a respondent mismatch or complainant mismatch makes the composite link false. No new closed-world assumption, shared-residence condition for third-party outsider status, or factual presumption of commission has been introduced.

## Verification

Code commits:
- Definition composition: `cae9497c5ae992c9627dbb80697243254c1c146e`.
- Verification regressions: `b643be97380194894dcf163edf33918298aabffa`.

Exact-head full CI for the combined implementation is pending. The executable inventory must pass before this increment is accepted.

## Boundaries and remaining work

The composite joins statutory identity and attribution routes; it does not establish the truth of the underlying allegations, authenticate a real-world actor, or determine the evidence required by a court. The s 1(2)(a) Protection from Harassment Act remedy and s 1(2)(b) simultaneous-application rule remain separate unimplemented A5 work. Independent South African legal review remains a separate gate.


## B1 register reconciliation — 25 December 2026

The source hierarchy for the respondent, third-party actor, weapon, public-health-establishment official and s 1(2)(a)–(c) units has also been reconciled against the existing exact Gazette collation records. The 15 affected rows in both source/b1-nested-source-unit-register-2026-12-23.md and source/b1-source-unit-locator-ledger-2026-12-23.md now record their parent/child structure, cumulative versus alternative legal effect, Gazette locator and source-note pointer. The s 1(2)(a) and (b) rows now point to their existing typed remedy-preservation and concurrent-application predicates in Model.lean, with PHA merits retained as an external input; see `source/section-1-third-party-remedy-and-concurrent-application.md`. The s 1(2)(c) row points to the composite attribution implementation. This is a bounded source-register update, not closure of all section 1 units or the wider B1 gate.


## Exact-head acceptance

The respondent/third-party identity composition and its negative mismatch regressions passed exact-head full CI in [run 51772188889](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51772188889) for code head `c71f72ac834256b451846183d72eaec548761004`, including the executable model inventory. The B1 source-unit and locator ledger updates are documentation-only commits after that code head.


## A5 operative consumer completion — 29 December 2026

The earlier statement that s 1(2)(a)–(b) remained unimplemented is superseded. Section 1(2)(a)'s Protection from Harassment Act remedy gateway and s 1(2)(b)'s simultaneous DVA s 4 application route are typed in `DomesticViolence/Model.lean` and composed with the identity-linked third-party/respondent attribution. The PHA harassment merits test remains an explicit external-law input. Exact-head full CI [52158046272](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52158046272) passed at code head `023856e469b5cad89837f538abffd9e6a64388fe`, including executable inventory. **Accepted bounded A5 consumer increment.**
