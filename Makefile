# Build a fresh copy of the explorer for the chosen district.
# Usage:  make all DISTRICT=9 EXCLUDE="26163984100 26163985300"

DISTRICT ?= 9
EXCLUDE ?=
PY ?= python
PYTHONPATH := src

export PYTHONPATH

.PHONY: all fetch streets precincts name maps locator interactive publish clean

all: fetch streets precincts name maps locator interactive

fetch:
	$(PY) pipelines/fetch_district.py --district $(DISTRICT) $(if $(EXCLUDE),--exclude $(EXCLUDE))

streets:
	$(PY) pipelines/fetch_district_streets.py --district $(DISTRICT)

precincts:
	$(PY) pipelines/fetch_precincts.py --district $(DISTRICT)

name:
	$(PY) pipelines/name_tracts.py --district $(DISTRICT)

maps:
	$(PY) pipelines/map_district.py --district $(DISTRICT)

locator:
	$(PY) pipelines/make_locator_map.py --district $(DISTRICT)

interactive:
	$(PY) pipelines/make_interactive_map.py --district $(DISTRICT)

# Copy the built explorer into docs/ for GitHub Pages.
publish: interactive
	cp output/district_$(DISTRICT)_explorer.html docs/index.html
	@echo "Published docs/index.html for HD-$(DISTRICT)"

clean:
	rm -rf cache/ output/
