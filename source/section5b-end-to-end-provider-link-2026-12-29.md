# DVA section 5B end-to-end provider continuity — 29 December 2026

## Active implementation

`DVAActOnly.Section5BEndToEndLink` is imported by `DomesticViolenceActCore`. It composes four existing DVA-only statutory interfaces:

1. lawful service of the s 5B(1) direction on the qualified provider, using prescribed service or court-authorised alternative service;
2. the provider's s 5B(3) response record and five ordinary-court-day deadline (with the existing extension/cancellation rules retained in `Section5BProviderDuties`);
3. the s 5B(6) removal/disabling-order target, including same-time protection-order issuance and the provider/communication target; and
4. the s 5B(7) respondent notification duty, including the 48-hour window, electronic communication, direction reference number and issuing court address.

The composition requires the same provider identity across direction service, response, removal-order target and respondent notification. It also binds the response direction identity to the served direction and requires the response deadline to be satisfied.

## Deliberate boundaries

- The composition does not invent an information identity field absent from the existing source-supported response record.
- Extension and cancellation applications remain separately represented by the existing same-service/same-provider link structures.
- The four s 5B(11) offence routes remain linked to s 17(3)(a)–(d) by `DVAActOnly.Section17ECSP`, including distinct service-provider/employee actor and penalty treatment.
- The actual live provider register/list is an external operational fact. The Act-only model formalises the statutory maintain/update/availability duties; live list evidence is not a completion criterion under the scope mandate.
- Prescribed forms and external procedures remain opaque inputs; no external instrument is imported.

## Verification

Exact-head full CI [52502209978](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52502209978) passed at code head `fc8ee13530ab174c76d494fbbc96be4cfe1eee97`, including whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory.

## Remaining acceptance

This closes the missing end-to-end provider continuity composition only. The remaining s 5B–5C work is per-unit source/version and semantic acceptance, complete s 5C scenario regressions, source-to-Lean reverse traceability and independent legal review.
