# U-366 — capture statutory source-use-site bijection and U-082 disposition

**Date:** 2 January 2027  
**Status:** FORMAL SOURCE-USE-SITE CROSSWALK ACCEPTED; s 6A commencement remains separately unresolved  
**DVA anchor:** s 1(1), definition of “capture”; operative uses in ss 4, 4A, 5 and 6  
**Related work:** U-340, U-082  
**Implementation head:** `54906bf8cf5292f73aed5de107c8612fed430f37`  
**Exact-head full CI:** [53332051006](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53332051006) — SUCCESS, including the DVA-only boundary, proof-hole scan, full Lean build and executable model inventory.

## 1. Work completed

U-366 adds a statutory source-use-site type and a total mapping to the existing consumer-kind type in `DVAActOnly/CaptureConsumers.lean`.

The 17 source-use-site classes are:
- s 4(7)(a): application; supporting affidavit; other prescribed information.
- s 4A(9)(b): monitoring application; monitoring notice; respondent return of service; station-commander return of service; other prescribed information.
- s 5(3)(c)(ii): interim protection order.
- s 5(4)(c): no-interim-order return of service.
- s 5(5)(b): anticipated-return-date notice.
- s 5(7)(a): respondent-side return of service.
- s 5(8)(a): complainant-side return of service.
- s 6(6)(b): final protection order; warrant of arrest; respondent return; complainant order-and-warrant return.

The two “other prescribed information” classes remain opaque; no prescribed content or form is invented.

## 2. Formal guarantees

Lean proves the 17-entry source-site inventory is complete and duplicate-free; every constructor belongs to it; provision/site identifiers are unique; mapped consumer kinds are duplicate-free; the mapped list equals the existing 17-kind consumer inventory; and every consumer has a corresponding source site. The active core projects completeness, exact mapping and uniqueness; `Main.lean` emits the inventory in the executable report.

These checks complement the existing ss 4, 4A, 5 and 6 lifecycle predicates, identity joins and positive/negative regressions.

## 3. Act-only scope and s 6A boundary

The DVA's definition of capture refers to the integrated electronic repository and to manner and format provided for in directives contemplated by s 6A(3)(i). The model retains these as opaque statutory predicates/inputs. It imports no directive content, other statute, administrative evidence or operational assumption.

The permitted source corpus does not establish an effective commencement date for s 6A. That remains an unresolved statutory commencement boundary; no date is inferred.

**Actual repository establishment, directive publication/content and external operational availability are not acceptance prerequisites.** They are outside the binding Act-only project corpus. Their exclusion does not weaken the capture predicate: the model still requires a DVA-qualified repository, document storage, repository identity equality, and both opaque manner and format conditions.

## 4. U-082 disposition

The formal document/source-use-site universe is enumerated as 17 classes and mapped exactly to the 17 consumer kinds. The nine U-340 lexical occurrences are assigned to the definition and operative ss 4, 4A, 5 and 6 source-use-site groups. The source-site inventory is duplicate-free and complete by constructor; the mapped consumer inventory is exact, duplicate-free and exhaustive. Section-specific lifecycle modules retain statutory triggers and identity joins.

Accordingly, the Act-only formalisation portion of U-082 is **ACCEPTED**. The s 6A commencement question remains a separate unresolved statutory source hold; it does not keep the A5 capture term open. Independent qualified South African legal review remains a whole-project release gate, not a per-term implementation dependency.

## 5. Acceptance

- [x] All nine U-340 occurrence locators assigned to the definition or operative DVA provisions.
- [x] All 17 statutory source-use-site classes enumerated.
- [x] Total source-site-to-consumer mapping implemented.
- [x] Inventory length, constructor completeness and duplicate-freedom proved.
- [x] Provision/site identifier uniqueness proved.
- [x] Exact equality with the existing consumer inventory proved.
- [x] Reverse consumer coverage proved.
- [x] Active-core projections and executable inventory output added.
- [x] Existing section-specific lifecycle joins and regressions retained.
- [x] Exact-head full CI passed.
- [x] External directive/repository operation excluded from the acceptance denominator.
- [ ] s 6A commencement boundary: unresolved pending permitted statutory evidence; no date inferred.
- [ ] Independent qualified South African legal review: whole-project release gate.

**A5 effect:** capture is accepted as the 48th of 52 bounded per-occurrence term dispositions. Remaining terms: child, clerk of the court, close relationship and harassment — **48/52 accepted; 4/52 open**. This is term-disposition accounting, not a whole-project legal-completeness percentage.
