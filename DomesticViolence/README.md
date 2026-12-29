# Legacy DomesticViolence model tree — OUT OF SCOPE

**Status:** quarantined historical work; not part of the DVA-only formalisation.

This directory contains legacy models that predate the binding DVA-only scope mandate in `docs/DVA_SCOPE_MANDATE.md`. It includes or references delegated regulations, prescribed forms, directives, National Instructions, external statutes, external institutional instruments and other material outside the permitted corpus.

- This directory is not declared as a Lake library in `lakefile.lean`.
- It is not imported by `DomesticViolenceActCore.lean` or the `dvaFormalisation` executable.
- Its declarations, tests, source references and historical milestones are excluded from DVA completion accounting.
- No further work in this directory may be represented as DVA formalisation.
- Do not use its proclamation-derived commencement dates or external-law definitions to ground active DVA propositions.
- Preserve it only for historical provenance. Any future reactivation requires explicit user authorisation and a separate project scope.

The active DVA-only implementation is under `DVAActOnly/`, with `DomesticViolenceActCore.lean` as its integration boundary. The controlling scope and quarantine records are:

- `docs/DVA_SCOPE_MANDATE.md`
- `docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md`
- `source/dva-provision-version-interval-register.md`
