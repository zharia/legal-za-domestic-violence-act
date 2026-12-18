.PHONY: setup build run verify clean

setup:
	lake update

build:
	lake build

run:
	lake exe dvaFormalisation

verify: build run

clean:
	lake clean
