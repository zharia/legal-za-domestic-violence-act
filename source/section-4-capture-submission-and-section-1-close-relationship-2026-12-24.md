# Section 4 capture/submission boundary and section 1 close-relationship regressions

Date: 24 December 2026

## Scope

This increment formalises two distinct Act-only matters:
- DVA s 4(1)(b)(i)-(ii) and s 4(7)(a)-(b), as amended;
- DVA s 1(1)(f), the close-relationship domestic-relationship alternative.

No regulations, prescribed forms, or administrative system implementation is formalised here. The repository capture qualification remains dependent on s 6A(3)(i) directives and the separate commencement/operability issue remains open.

## Task 1 — Section 4(7) capture and immediate-submission boundary

The existing model represented repository capture under s 4(7)(a) and immediate submission under s 4(7)(b), but the immediate-submission facts used a broad ordinary-lodgement Boolean. The new Section4BApplicationRoute makes the two s 4(1)(b) routes explicit:
- ordinaryUnder4b1: the ordinary clerk/electronic-court-address route;
- urgentDirectUnder4b2: the narrow urgent direct-to-court route outside ordinary court hours or on a non-court day, subject to court direction.

Section4CaptureSubmissionBoundaryLink now joins the route to the document-specific capture record:
- repository capture is required for either s 4(1)(b) route under s 4(7)(a);
- on the ordinary s 4(1)(b)(i) route, s 4(7)(b) immediate submission is activated and the submitted application identity must equal the captured application identity;
- on the urgent direct s 4(1)(b)(ii) route, the urgent statutory gateway must be present, and the ordinary-route submission duty is not activated.

The model therefore rejects both route conflation and document substitution. It does not claim that repository establishment or the real-world capture event is operationally verified beyond the explicit capture-evidence predicates.

## Task 2 — Section 1(1)(f) close-relationship factor coverage

CloseRelationshipJudicialAssessment.Valid remains provisional: a court evaluative conclusion plus a non-empty selection of the five listed criteria. It does not make all five factors cumulative mandatory conditions.

Added individual regression examples for each of:
1. degree of trust;
2. dependence and commitment;
3. duration;
4. frequency of contact;
5. intimacy.

Each factor is independently capable of satisfying the model's non-empty consideration condition when the court reaches the close-relationship conclusion. The existing negative regression remains: a court conclusion with no listed criterion recorded does not satisfy the current model.

The five criterion-evidence propositions remain distinct from the five criterion-considered propositions. This increment does not add a requirement that every factor have positive evidence, nor does it resolve the precise legal interpretation of “with regard to the following criteria” and the terminal “or”. U-083 remains open for independent legal review. The shared/former-shared-residence requirement remains confined to s 1(1)(f), and the same-party residence correlation remains separately enforced.

## Verification boundary

The immediately preceding section 5B/17 code head c14787bdf5189b06232a363c316520f678651e92 passed exact-head workflow 51668821533, including executable model inventory.

This increment is later code and is not covered by that run. Current code head after the section 4 and section 1 changes: 1d1305d2c9a39c73d3bbf072da3933d227c546cf. Exact-head CI for this code head is pending. Do not mark these changes CI-accepted until all workflow stages, including executable model inventory, pass.

## Outstanding

- U-082: complete source-supported document-universe assurance; preserve distinction between statutory capture duty and actual repository operation; keep s 6A commencement and directive dependencies separate.
- U-083: legal interpretation of the close-relationship criteria phrase and terminal “or”; do not impose cumulative factor requirements pending resolution.
- U-087: complete s 4–6 lifecycle reconciliation, especially the source/version and commencement gates.
- A1/A3 and A5 remain open for primary-source authority/commencement and whole-Act definition-consumer reconciliation.
 

## Exact-head verification correction

Run 51669459258 for code head 1d1305d2c9a39c73d3bbf072da3933d227c546cf passed the full Lean build but failed in executable inventory on two section 4 dependent route-projection proofs. The theorem proof projections have been rewritten to reduce the route-specific match using the supplied equality. Corrected code head: 3ac97ac80cacbf8b326ac76969a403331077e21f. Exact-head CI remains pending.
 

## Latest exact-head CI — section 4 projection correction

Corrected code head 996911f0f21b0758946602dc3b2402d6d5e5da14 is under exact-head workflow 51669715985. Whitespace validation, proof-hole scan, Lake resolution and full Lean build have passed; executable model inventory remains in progress. Full acceptance remains withheld.

## Section 4(7)(a) document-identity uniqueness refinement

The document inventory already count-checks the supplied supporting-affidavit and prescribed-information lists and checks each listed capture event's section, clerk and capture qualification. That did not prevent the same document identity from being repeated across the application and a separately enumerated attachment, or across the two attachment classes. Added a combined identity sequence comprising the application, every supporting affidavit and every prescribed-information item, with a no-duplicates condition across the entire sequence. A regression reuses the application's identity as an affidavit and is rejected.

This closes one model-level omission/duplication avenue. It does not prove that the inventory is complete against the real-world repository, that no document was omitted before the model was populated, or that a capture event actually occurred. Source completeness, actual repository operation and s 6A(3)(i) commencement/directive dependencies remain separate.

## CI diagnosis and correction — U-082 inventory uniqueness (24 December 2026)

Exact-head workflow [51672200869](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51672200869) built the formalisation but failed during executable model inventory. The positive section 4 capture fixture did not unfold the newly introduced `Section4RepositoryCaptureDocumentIdentities` helper, leaving its `List.Nodup` goal unreduced. This was a regression-proof elaboration omission, not a defect in the model predicate. The positive fixture proof now explicitly unfolds the identity helper. The negative duplicate-identity fixture remains in place. Corrected code head `a5505aff02e06c40db39d96d472c7af69220904e` is pending a fresh exact-head full workflow; no acceptance is claimed until the executable inventory passes.
