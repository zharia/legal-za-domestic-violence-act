.PHONY: setup build build-act-only run verify check-scope clean

setup:
	lake update

build:
	lake build dvaFormalisation

build-act-only:
	lake build DomesticViolenceActCore

run:
	lake exe dvaFormalisation

check-scope:
	bash scripts/check-dva-only-import-boundary.sh

verify: check-scope build run

clean:
	lake clean
