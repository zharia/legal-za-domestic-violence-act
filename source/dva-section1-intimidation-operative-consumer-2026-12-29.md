# DVA section 1 intimidation — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “intimidation”, as amended by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed pp. 14–16. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first definition and refinement record: `source/dva-section1-intimidation-2026-12-27.md`.

## Source-first semantic check

The four statutory paragraphs are represented as eight concrete routes: actual physical violence; actual property damage; threats of physical violence; threats of property damage; deprivation of liberty; threat of deprivation of liberty; electronic threat of physical violence inducing fear; and electronic threat of property damage inducing fear.

The target of violence/threat/property damage may be the complainant or another person. All routes share the cumulative intent to compel the complainant to do or refrain from doing an act that the complainant has a lawful right to do or refrain from doing. The electronic routes additionally require electronic conveyance and induced fear. The received-threat mode requires the complainant to receive the threat; the conveying mode does not add that receipt condition. The two lawful-choice alternatives and the selected lawful-right evidence remain distinct.

## Act-only operative consumer

Direct symbol search identifies the section 1 domestic-violence umbrella as the direct typed consumer. The umbrella maps the intimidation constructor to its statutory form, binds the complainant identity and delegates to the typed predicate. The Act-only core also exposes the typed electronic-disclosure condition for the electronic route. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence.

Added a positive s 5(2) regression using physical violence against another person, with the intent directed at compelling the complainant and the corresponding lawful-right condition present. A negative regression rejects the same route when the selected lawful-right condition is absent.

## Boundary

No external criminal-law definition of violence, property damage, threat or deprivation of liberty is imported. The DVA's “complainant or any other person” scope is retained.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `6e9debe4bfab73cbf260a362334244ecfb314c80`. Exact-head full CI [52413740491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413740491) is running; this increment is not yet accepted.
