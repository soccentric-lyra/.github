# Makefile — standard fleet entry point.
#
# This repository does not use Make to build anything. The build and clean
# targets are deliberate no-ops so automation can run the same commands in
# every repository without special-casing this one.

.PHONY: all build rebuild clean help

.DEFAULT_GOAL := help

all: build

build:
	@echo ".github: nothing to build (this repository has no build step)."

rebuild: clean
	@"$(MAKE)" --no-print-directory build

clean:
	@echo ".github: nothing to clean (this repository has no build step)."

help:
	@echo ".github — available targets:"
	@echo "  make build   Print a no-op build message"
	@echo "  make rebuild Clean, then build (no-op)"
	@echo "  make clean   Print a no-op clean message"
	@echo "  make help    Show this help"
