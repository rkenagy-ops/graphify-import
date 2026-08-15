# Makefile — build and run graphify via Docker or Podman (issue #1)
#
# Auto-detects docker; falls back to podman.
# Override: make RUNTIME=podman build

RUNTIME ?= $(shell command -v docker 2>/dev/null || command -v podman 2>/dev/null)
COMPOSE  := $(RUNTIME) compose

# Directory to index (override with: make index SRC=/path/to/project)
SRC ?= $(CURDIR)

.PHONY: build up down index logs

## Build the graphify image
build:
	$(COMPOSE) build

## Start the MCP HTTP server (set GRAPHIFY_API_KEY in your shell first)
up:
	$(COMPOSE) up mcp

## Stop the MCP HTTP server
down:
	$(COMPOSE) down

## Index SRC into ./graphify-out/graph.json
## Usage: make index  OR  make index SRC=/path/to/project
index:
	$(COMPOSE) run --rm \
		-v "$(SRC):/src:ro" \
		--profile cli \
		graphify build /src --output /data/graph.json

## Tail MCP server logs
logs:
	$(COMPOSE) logs -f mcp
