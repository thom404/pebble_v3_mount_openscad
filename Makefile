# Build targets for a parametric OpenSCAD project.
#
#   make              # STL + 3MF into out/
#   make png          # preview image into out/
#   make clean
#   make help
#
# Override the model or output name on the command line:
#   make MODEL=parts/bracket.scad NAME=bracket
#   make OPENSCAD=/path/to/openscad

OPENSCAD      ?= openscad
OUT           ?= out
MODEL         ?= model.scad
NAME          ?= $(basename $(notdir $(MODEL)))
EXTRA_SOURCES ?=

# OpenSCAD 2025 and newer take a value for --render; the dev container image is
# pinned to such a build. On OpenSCAD 2021.01 use PNG_FLAGS without "=true".
PNG_FLAGS ?= --imgsize=1600,1200 --viewall --autocenter --render=true

# BOSL2 is vendored as a git submodule in vendor/BOSL2. OpenSCAD finds
# `include <BOSL2/...>` through OPENSCADPATH, so no global library install is
# needed.
export OPENSCADPATH := $(CURDIR)/vendor

STL     := $(OUT)/$(NAME).stl
THREEMF := $(OUT)/$(NAME).3mf
PNG     := $(OUT)/$(NAME).png

SOURCES := $(MODEL) $(EXTRA_SOURCES) $(wildcard lib/*.scad) vendor/BOSL2/std.scad

.PHONY: all stl 3mf png clean check-deps help

.DEFAULT_GOAL := all

all: check-deps stl 3mf

stl: check-deps $(STL)
3mf: check-deps $(THREEMF)
png: check-deps $(PNG)

help:
	@echo "Targets:"
	@echo "  make            Build $(STL) and $(THREEMF)"
	@echo "  make png        Build $(PNG)"
	@echo "  make clean      Remove $(OUT)/"
	@echo
	@echo "Variables: MODEL=$(MODEL) NAME=$(NAME) OUT=$(OUT) OPENSCAD=$(OPENSCAD)"
	@echo "           EXTRA_SOURCES=$(EXTRA_SOURCES) PNG_FLAGS=$(PNG_FLAGS)"

$(OUT):
	mkdir -p $@

$(STL): $(SOURCES) | $(OUT)
	$(OPENSCAD) -o $@ $(MODEL)

$(THREEMF): $(SOURCES) | $(OUT)
	$(OPENSCAD) -o $@ $(MODEL)

$(PNG): $(SOURCES) | $(OUT)
	$(OPENSCAD) -o $@ $(PNG_FLAGS) $(MODEL)

# Fail early with a readable message instead of an include error.
check-deps:
	@test -f vendor/BOSL2/std.scad \
		|| { echo "BOSL2 missing - run: git submodule update --init --recursive"; exit 1; }
	@test -f $(MODEL) || { echo "Model $(MODEL) not found (override with MODEL=...)"; exit 1; }

clean:
	rm -rf $(OUT)
