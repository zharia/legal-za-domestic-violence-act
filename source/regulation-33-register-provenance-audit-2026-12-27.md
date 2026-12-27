# Regulation 33 register source-artifact provenance audit — 27 December 2026

## Scope

This audit records the model-to-evidence links for Regulation 33(1)–(3), focusing on the register, ICMS and repository records. It is a targeted provenance audit, not a line-by-line transcription of the Gazette.

## Model refinement

Regulation33RegisterSourceEvidence now distinguishes the generated artefact used by an ICMS capture or repository upload from the source artefact to which that operation refers. The following source references are explicit:

| Operation | Source artefact reference required |
|---|---|
| Notice ICMS capture | noticeICMSCaptureSourceArtifactIdentity = noticeArtifactIdentity |
| Notice repository upload | noticeRepositoryUploadSourceArtifactIdentity = noticeArtifactIdentity |
| Outcome repository upload | outcomeRepositoryUploadSourceArtifactIdentity = outcomeArtifactIdentity |
| Related outcome-order ICMS capture, when an order exists | outcomeOrderICMSCaptureSourceArtifactIdentity = relatedOrderArtifactIdentity |

The generated capture/upload artefact identities remain distinct from the referenced source artefact identities. This is intentional: the model does not assume that a captured or uploaded copy is byte-identical to the source object. Instead, it requires an explicit provenance reference to the exact source artefact. The existing identity equality between each generated artefact and the identity recorded in its operation record remains in force.

The related-order reference is conditional. When no related order exists, the related-order ICMS capture record, generated artefact, and source-artefact reference must all be absent. When the related order exists, the source reference must point to that order's artefact.

## Regressions

The positive fixture binds all four operations to their corresponding source artefacts. Negative examples reject an ICMS capture naming a different notice source artefact; a notice repository upload naming a different notice source artefact; an outcome repository upload naming a different outcome source artefact; and a related-order ICMS capture naming a different order source artefact.

These tests address provenance linkage. They do not prove that an external system actually performed the capture/upload, that a human verified authenticity, or that the destination accepted or retained the file; those remain represented by separate evidence predicates and the external-fact boundary.

## Verification

The change is committed directly to main. Exact-head CI is pending at the time of this audit entry. The required acceptance stages remain patch validation, proof-hole scan, pinned Lean build and executable model inventory.


### Regulation 33 per-row register identity binding — 27 December 2026

The source-evidence model now carries a separate parent-register identity for the notice register row and outcome register row, and conditionally for the related-order register row. Each must equal the stable register identity already established by the integrated entry. The related-order row's parent-register identity must be absent when no related order exists. Added negative regressions for a notice row, outcome row or related-order row imported from a different register despite otherwise matching notice/matter/clerk identities. This closes a provenance gap where the top-level register identity was correct but an individual source row could have originated from another register. Exact-head CI pending.


### Regulation 33 register outcome uniqueness — 27 December 2026

`Regulation33RegisterCollectionCompliant` now requires both notice identities and outcome identities to be unique across the finite register collection. Added a negative regression with two distinct notice identities but the same outcome identity; the collection is rejected. This prevents one disposition from being silently represented as the outcome of multiple separately registered appeal/review notices. The rule is applied at collection level and does not prohibit multiple notices relating to the same matter. Exact-head CI pending.
