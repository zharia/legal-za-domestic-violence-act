# DVA Schedule — text-only formalisation (27 December 2026)

**DVA anchor:** section 20 and the Schedule.  
**Amending provision:** Domestic Violence Amendment Act 14 of 2021, section 27, substituting DVA section 20 and inserting the Schedule.  
**Permitted source:** Act 14 of 2021, Schedule (section 20), Government Gazette 45824, 28 January 2022, printed pages 66–67.  
**Official enacted text:** https://www.justice.gov.za/legislation/acts/2021-014.pdf  
**Lean module:** `DomesticViolence/Schedule.lean`.  
**Act-only aggregate:** `DomesticViolenceActCore.lean`.

## Scope decision

The Schedule is part of the DVA text because DVA section 20 directs that the laws named in the Schedule are amended to the extent indicated in its third column. The Schedule itself is therefore in scope. The project does not formalise the resulting law of any target enactment. The Criminal Procedure Act, Firearms Control Act, Protection from Harassment Act and Superior Courts Act are named only because the DVA Schedule names them. Their provisions, operation, interpretation and consequences are outside this project.

## Formalised content

The Lean module records the four Schedule rows as literal amendment instructions:

1. Act 51 of 1977 — Criminal Procedure Act, 1977 — section 40(1)(q).
2. Act 60 of 2000 — Firearms Control Act, 2000 — Schedule 2, item 7(e).
3. Act 17 of 2011 — Protection from Harassment Act, 2011 — sections 1(2) and 10(5)(a).
4. Act 10 of 2013 — Superior Courts Act, 2013 — section 47(1).

Each row retains the third-column amendment instruction as text. No target-Act predicate, offence, power, procedure, jurisdictional effect or other downstream legal rule is encoded.

## Implementation

Replaced the former `Schedule.lean` model, which encoded operative effects in the CPA, Firearms Control Act and Protection from Harassment Act, with `DVAScheduleEntry`, the four-entry `dvaScheduleEntries` inventory, and decidable count assertions. Imported this text-only module into `DomesticViolenceActCore`.

## Verification status

The change is included in the Act-only build target. **Accepted at code head:** `6e560c7429257e333f79e6f62c4cfe7e9960a398`. Exact-head workflow [52157559410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52157559410) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable inventory. The run built `DomesticViolenceActCore` and `dvaFormalisation`. Later comment, executable-output and documentation commits are not covered by this run; their exact-head workflow remains pending.

## Remaining work

This closes only the text-inventory representation of the four Schedule entries. It does not close the full DVA Schedule audit, the Act-wide source reconciliation, the amendment chronology, or the complete Act-only import audit.

## Supersession — active DVA-only interfaces (29 December 2026)

The text-only state described above was an interim scope correction and is superseded by the active five-interface implementation in `DVAActOnly/Schedule.lean`. The four amendment-group inventory is retained, but the five DVA contributions are now typed and regression-tested. The active core exposes the five-target theorem. Exact-head full CI [52486463029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52486463029) passed, including executable model inventory. The target Acts are still not formalised generally; FCA conviction/enquiry conditions remain external inputs. See `source/section-20-schedule-formalisation-audit-2026-12-23.md` and B2 row AR-091.
