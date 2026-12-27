.PHONY: setup build build-act-only run verify clean

setup:
	lake update

build:
	lake build

build-act-only:
	lake build DomesticViolenceActCore

run:
	lake exe dvaFormalisation

verify: build run

clean:
	lake clean
