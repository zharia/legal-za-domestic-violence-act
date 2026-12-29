> **OUT OF SCOPE / QUARANTINED — historical legacy record:** The version-selector references in this note concern the legacy `DomesticViolence/ProceedingsAndCosts.lean` model and proclamation-derived effective dates. That module is not imported into the active DVA-only core. The active representation is `DVAActOnly/Section10Variation.lean`; no commencement interval is assigned from an excluded proclamation.

# Section 10(1)(b) — opposition notice destinations

**Date:** 23 December 2026  
**Provision:** DVA s 10(1)(b).  
**B1 candidate units:** `DVA:s-10:L1737:1`, `DVA:s-10:L1738:a`, `DVA:s-10:L1742:b` (snapshot candidates; exact hierarchy and Gazette/version validation remain open).  
**Lean:** `DomesticViolence/ProceedingsAndCosts.lean` — `Section10VersionedOppositionFacts`, `Section10VersionedOppositionCompliant`, `section10_act14_opposition_requires_both_destinations`, `section10_act14_opposition_rejects_missing_court_notice`, `section10_opposition_missing_other_party_notice_rejected`.

## Formalised rule

Where the opposing party opposes a variation/set-aside application, the written notice of opposition must be given to **both** the clerk of the court and the other party within ten days after service of the notice under s 10(1)(a), and must set out the grounds and facts relied upon. The previous model's single undifferentiated `writtenNoticeOfOpposition` fact did not establish either statutory destination. It has been replaced by separate court and other-party notice facts, both required on the opposition route.

## Regression coverage

- The Verification example projects both required notice destinations.
- Positive theorem derives the conjunction of both recipient requirements.
- Negative theorem rejects a missing court notice.
- Negative theorem rejects a missing notice to the other party.
- The ten-day deadline and grounds/facts requirement remain in the same conditional opposition rule.

## Verification

Code commits: `194583d2835626883e2b3a31a7c72b17e446b547` and `07838bc019bd07899b20f65481532487da7b54ab`. An earlier model mistakenly named the clerk rather than the court. That model's passing run is not counted. The corrected recipient and commencement-version models, together with final-order identity regressions, passed exact-head full CI at code head `c0ea4bed8741c48aacd2fd7c77a5c356cfdd6170` in [run 51437413227](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51437413227).

## B2 disposition

Primary authority: Act 14 of 2021, s 16, GG 45824, printed p. 52; the official Gazette text says “the other party and the court”. The replacement applies from 14 April 2023 under Proclamation R.117, GG 48419. B1 candidates `DVA:s-10:L1737:1`, `DVA:s-10:L1738:a`, and `DVA:s-10:L1742:b` correspond to s 10(1), s 10(1)(a), and s 10(1)(b), respectively. The original Act 116/1998 text is at GG 19537, printed p. 16; it did not contain the express ten-day opposition procedure. The versioned model rejects backdating the inserted duty. AR-063 remains partial pending full s 10 semantic audit and historic version modelling. This closes only the recipient-destination distinction.


## Version-selector correction — 25 December 2026

The s 10(1)(b) version selector previously used a field named conductDate. That incorrectly made the opposition rule's historical/current version depend on the date of the underlying domestic-violence conduct. The field is now applicationDate, representing the s 10 variation/set-aside application to which the opposition relates. The application-date boundary remains explicit. The treatment of an opposition step taken after commencement in an application filed before commencement is not resolved by the source wording alone and remains a separate transitional-law review item.

Exact-head CI [51773109284](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773109284) queued; acceptance pending.


## Exact-head acceptance — application-date selector

The application-date selector correction passed exact-head full CI in [run 51773324420](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51773324420), code head 75efba06e1fe647800b14bf6725e143d952c71d6. The first run exposed an over-broad verification rename that accidentally changed one unrelated s 17 conduct-date reference; that reference was restored. The corrected exact-head run passed whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Pending-proceedings transition treatment remains open for legal review.
