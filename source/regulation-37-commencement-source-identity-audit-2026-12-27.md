# Regulation 37 — commencement instrument identity continuity

Date: 27 December 2026

## Scope and source

Regulation 37 provides that the Domestic Violence Regulations, 2022 commence on publication. The commencement record identifies publication in Government Gazette 48428, Government Notice R.3289, dated 14 April 2023. The official instrument is the Department of Justice publication at:

`https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf`

## Model change

The previous model linked the commencement source packet to the expected Gazette number, notice number and date, and required positive document/artifact identities. It did not bind the instrument identity represented by the commencement event to the instrument identity appearing in the commencement entry/source record.

The event now carries a positive `instrumentIdentity`. The source evidence carries:
- `instrumentIdentityInCommencementEntry`;
- `instrumentTitleInSource`; and
- `commencementDateInInstrument`.

The linked predicate requires each to agree with the commencement event. The source's existing Gazette number, notice number, publication date, locator, origin and authenticity requirements remain in force.

## Regressions

Added negative regressions rejecting:
- a commencement-entry instrument identity substituted independently of the event;
- a different instrument title in the source; and
- an instrument commencement date different from the event date.

The positive fixture carries one instrument identity through the commencement event and its source record.

## Boundaries

The numeric identity is an internal correlation key, not a statutory identifier or proof of authenticity. The model does not independently verify the Gazette's contents or calculate dates. It makes the documentary continuity explicit while leaving source authentication and legal interpretation externally reviewable.

## Verification

Semantics commit: `5ea5ee1ed391645f2c08675066e137cd4be80a32`.
Verification commit: `028dfabaeff02b130a17dd9dbcc137a85a97f1e4`.

Exact-head full CI is pending. Acceptance requires the full Lean build, proof-hole checks and executable model inventory on the exact verification head.
