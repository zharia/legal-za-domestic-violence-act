#!/usr/bin/env bash
set -euo pipefail

fail() {
  printf 'DVA-only scope check failed: %s\n' "$1" >&2
  exit 1
}

# The legacy aggregate is retained for provenance only and must never enter
# the active core, executable or Lake build graph.
if grep -Eq '^[[:space:]]*import[[:space:]]+DomesticViolence([.]|$)' Main.lean DomesticViolenceActCore.lean; then
  fail "legacy DomesticViolence import found in active entry points"
fi

if grep -Eq '^[[:space:]]*lean_lib[[:space:]]+DomesticViolence([[:space:]]|$)' lakefile.lean; then
  fail "legacy DomesticViolence library is declared in lakefile.lean"
fi

if grep -Eq '^[[:space:]]*import[[:space:]]+DomesticViolence([.]|$)' DVAActOnly/*.lean; then
  fail "legacy DomesticViolence import found in DVAActOnly modules"
fi

# Every active DVA module may depend only on other DVAActOnly modules or
# Lean's language/runtime libraries. External statutes and delegated-instrument
# models are data/opaque inputs, never imported legal modules.
while IFS= read -r line; do
  module="${line#*:}"
  module="${module#*import }"
  module="${module%% *}"
  case "$module" in
    DVAActOnly.*|Lean.*|Std.*|Init|Init.*) ;;
    *) fail "non-DVA import in active core: $line" ;;
  esac
done < <(grep -HnE '^[[:space:]]*import[[:space:]]+' DomesticViolenceActCore.lean DVAActOnly/*.lean || true)

# No proclamation-derived effective dates may enter the active DVA model.
if grep -R -nEi '(effective( from| on)?|commenced( on)?|in force from)[^[:cntrl:]]*(15 December 1999|31 March 2005|9 August 2010|1 April 2012|14 April 2023|3 April 2024)' DVAActOnly; then
  fail "proclamation-derived commencement date found in active DVAActOnly source"
fi

if grep -R -nE 'Proclamation[[:space:]]+(97|R[.]13|R[.]41|R[.]3|R[.]117)' DVAActOnly; then
  fail "excluded commencement proclamation cited in active DVAActOnly source"
fi

# Main is an inventory executable for the active DVA-only core, not a legacy
# aggregate or assistant/ontology runner.
if grep -Eq '^[[:space:]]*import[[:space:]]+(DomesticViolence[.]|assistant[.]|ontology[.])' Main.lean; then
  fail "Main imports an excluded project tree"
fi

printf 'DVA-only import boundary verified.\n'
