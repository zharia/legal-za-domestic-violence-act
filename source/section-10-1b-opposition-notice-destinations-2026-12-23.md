# Section 10(1)(b) — opposition notice destinations

**Date:** 23 December 2026  
**Provision:** DVA s 10(1)(b).  
**B1 candidate units:** `DVA:s-10:L1737:1`, `DVA:s-10:L1738:a`, `DVA:s-10:L1742:b` (snapshot candidates; exact hierarchy and Gazette/version validation remain open).  
**Lean:** `DomesticViolence/ProceedingsAndCosts.lean` — `Section10OppositionFacts`, `Section10OppositionCompliant`, `section10_opposition_requires_both_notice_destinations`, `section10_opposition_missing_clerk_notice_rejected`, `section10_opposition_missing_other_party_notice_rejected`.

## Formalised rule

Where the opposing party opposes a variation/set-aside application, the written notice of opposition must be given to **both** the clerk of the court and the other party within ten days after service of the application notice, and must set out the grounds and facts relied upon. The previous model's single undifferentiated `writtenNoticeOfOpposition` fact did not establish either statutory destination. It has been replaced by separate clerk and other-party notice facts, both required on the opposition route.

## Regression coverage

- The Verification example projects both required notice destinations.
- Positive theorem derives the conjunction of both recipient requirements.
- Negative theorem rejects a missing clerk notice.
- Negative theorem rejects a missing notice to the other party.
- The ten-day deadline and grounds/facts requirement remain in the same conditional opposition rule.

## Verification

Code commits: `194583d2835626883e2b3a31a7c72b17e446b547` and `07838bc019bd07899b20f65481532487da7b54ab`. Exact-head full CI [run 51432571776](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51432571776) completed successfully, including pinned Lean toolchain, whitespace validation, proof-hole scan, full build and executable model inventory.

## B2 disposition

AR-063 remains partial pending primary-source hierarchy/version validation and the rest of the s 10 semantic audit. This closes the two-recipient notice destination gap only.
