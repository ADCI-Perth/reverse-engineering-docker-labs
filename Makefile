# CYB307 labs (Mac/Linux). Windows: use .\re.ps1 instead.
TAG ?= $(or $(RE_TAG),latest)
export RE_TAG := $(TAG)
REG := ghcr.io/adci-perth
# Third-party image used by some weeks (pinned; keep in step with re.ps1 and the labs).
CYBERCHEF := ghcr.io/gchq/cyberchef:11.7.0

.PHONY: help pull build-base build-ghidra re stop-all clean-all check-setup

help:
	@echo "make pull | run-week1 | stop-week1 | re | stop-all | clean-all | check-setup"

pull:
	docker pull $(REG)/re-base:$(TAG)
	docker pull $(REG)/re-ghidra:$(TAG)
	docker pull $(CYBERCHEF)

build-base:
	docker build -t $(REG)/re-base:$(TAG) images/re-base

build-ghidra:
	docker build -t $(REG)/re-ghidra:$(TAG) images/re-ghidra

# make run-week1 or make run-week01  ->  labs/week01
run-week%:
	@n=$$(printf "week%02d" $(patsubst 0%,%,$*)); \
	test -f labs/$$n/docker-compose.yaml || { echo "No lab found for $$n."; exit 2; }; \
	cd labs/$$n && docker compose up -d && \
	echo "" && echo "$$n is running. Next steps:" && \
	echo "  docker exec -it $$n-workbench bash" && \
	{ ! grep -q "127.0.0.1:3070" docker-compose.yaml || echo "  Open http://localhost:3070 for Ghidra"; } && \
	{ ! grep -q "127.0.0.1:3071" docker-compose.yaml || echo "  Open http://localhost:3071 for CyberChef"; }

stop-week%:
	@n=$$(printf "week%02d" $(patsubst 0%,%,$*)); \
	test -f labs/$$n/docker-compose.yaml || { echo "No lab found for $$n."; exit 2; }; \
	cd labs/$$n && docker compose down

# Shortcut: shell in the running workbench (make re WEEK=2 for another week).
WEEK ?= 1
re:
	@n=$$(printf "week%02d" $(patsubst 0%,%,$(WEEK))); docker exec -it $$n-workbench bash

stop-all:
	@for d in labs/week*/; do (cd $$d && docker compose down); done

# Also removes the saved Ghidra settings volume. Files in workspace/ are kept.
clean-all:
	@for d in labs/week*/; do (cd $$d && docker compose down -v); done
	-docker volume rm cyb307_ghidra_config

check-setup:
	@bash scripts/check-setup.sh
