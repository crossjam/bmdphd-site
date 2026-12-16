POE=uv run poe

PORT ?= 0
SSH_KEY ?=
DRY_RUN ?= 0
DELETE ?= 0
IMPL ?= rs
FILES ?=
MD ?= lint

# This Makefile is a thin compatibility wrapper. The real task
# definitions live under [tool.poe.tasks] in pyproject.toml -- run
# `uv run poe` (or just `poe`, if installed) to list them directly.

help:
	$(POE)

check:
	$(POE) check

html:
	$(POE) html --MD $(MD)

clean:
	$(POE) clean

rebuild:
	$(POE) rebuild

serve:
	$(POE) serve --port $(PORT)

lint-md:
	$(POE) lint-md

format-md:
	$(POE) format-md --IMPL $(IMPL) $(if $(FILES),--FILES "$(FILES)")

rsync_upload:
	$(POE) rsync_upload --SSH_KEY "$(SSH_KEY)" --DRY_RUN $(DRY_RUN) --DELETE $(DELETE)

.PHONY: help check html clean rebuild serve lint-md format-md rsync_upload
