# Batch 16B — section 7 protection-order context and emergency relief joined to the s 5/s 6 lifecycle

**Date:** 1 January 2027  
**Provisions:** DVA ss 5, 6 and 7(1)–(4).  
**Module:** `DVAActOnly/Section7ProtectionOrderLifecycleJoin.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

Section 7 prohibition context already carried a protection-order identity, source section, court and parties. Section 7(4) emergency monetary-relief facts carried court and party identities but no protection-order identity. Neither context was required to resolve to the actual s 5 interim-order or s 6 final-order lifecycle, so a locally compliant s 7 context/relief record could remain detached from the protection order that carries it.

## Correction

Added a source-sensitive `DVASection7ProtectionOrderLifecycleFacts` that selects either the full s 5 interim-order prescribed lifecycle or the full s 6 final-order form/service/forwarding/capture lifecycle and binds protection-order identity, court, complainant and respondent. Added a prohibition-context lifecycle join. Added `protectionOrderIdentity` to s 7(4) emergency monetary-relief facts and a join requiring the relief order to use the same protection order, court and parties. Added extraction and wrong-order rejection theorems and active-core projections.

## Source boundary

The source discriminator remains the existing s 7 distinction between s 5 and s 6 protection orders. The joins do not change the s 7(4) financial-needs test, relief categories, court discretion or civil-judgment effect. The lower-level relief-issued predicate is a component; the active-core civil-judgment-effect conclusion is now available only through the complete lifecycle join (U-378).

## Verification

Implementation commit: `09fadc30beb09337050fcf44d64b08c46f065e33`. Exact-head full CI passed at `09fadc30beb09337050fcf44d64b08c46f065e33`, [workflow 53202589563](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53202589563), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-209 is closed** for this bounded s 7 context/emergency-relief lifecycle link.


## Batch 16B extension — complete section 7 order-context consumers and conditionality

The first U-209 increment joined the common s 7 prohibition context and s 7(4) emergency monetary relief to the source-sensitive s 5 interim-order / s 6 final-order lifecycle. The follow-on audit identified additional s 7 consumers whose order/court/party facts needed the same lifecycle binding.

Added route-specific wrappers for s 7(1)(a), (b), (d), (e), (f), (g) and (h), all consuming the exact route context and the same s 5/s 6 lifecycle. Existing s 7(1)(c) shared-residence prohibition and s 7(3) housing-payment joins are retained and exposed. The active core exposes each of the seven added route joins.

Added lifecycle joins for:
- s 7(5)(a)–(b) address omission and safety directions, including conditional identity/court binding only where a safety direction is actually issued;
- s 7(5)(c) child-address non-disclosure, binding the same order and complainant;
- s 7(6) child-contact power, binding the same order, court and respondent;
- s 7(7)(b) limited-period continuation, binding order and court only when both statutory opinion predicates are formed. The no-trigger branch remains free of an artificial order-continuation identity obligation.

**s 7(4A) boundary:** Do not force the substance-abuse enquiry chain into the issued s 6 final-order lifecycle. The enacted text makes the power depend on evidence adduced at a s 6 hearing and the court's probability satisfaction; it does not expressly condition the paragraph (a) power on a final protection order having been issued. The existing s 7(4A)(a)–(e) model retains its same-hearing, same-order-reference, respondent, report, certification and record-production links. The attempted final-order join was removed rather than silently adding an unexpressed prerequisite. This is a deliberate source-faithful boundary, not an unmodelled omission.

Implementation commits: `5f056afcac11b0609d2efe571a0dd9be10330b13`, `5cb8cbd2fc4d7f73ad41df41b009738d97931c98`, `5cb7b25987bd6ee4f6461ad37533f10c4e5388e0`, `f4a78b5183f91bf31dd6302307bbb046d9371ebb`, `c5d57a35768f30e9f6f3ab6e8f91dca4d154568e`, `32ba620e9e2d178d9069c01903b6b3b00a13c14c`, `66dc42c5d715bc827daa5501e7e12cb27baa4196`, `1bc1eb3318957b76ff2038a622321da0a5ce8c68`, `4542d17df537e3b8f2e671f2214ac814617df5e9`, `c8b5b5208c852fa2bf0925219923770a036ab1c4`.

Exact-head full CI passed at `59d5c5c18ebfee7426c42db7fbde8f5e02bb15c1`, [workflow 53203983930](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53203983930), including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-209 is closed** for the section 7 lifecycle integration and the bounded route/conditionality corrections.
