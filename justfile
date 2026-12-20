# Entry points for people and CI. The shared lint.yml runs `just check`.

set shell := ["bash", "-euo", "pipefail", "-c"]

# List the recipes.
default:
    @just --list

# Install the pinned tools and the git hooks.
setup:
    mise install
    prek install

# Every hook on every file.
lint:
    prek run --all-files --show-diff-on-failure

renovate_version := "45.43.2"

# Project-wide check: validate the Renovate preset files as inherited config
# (--no-global, so global-only settings fail) with a pinned
# renovate-config-validator, run through npx on the node that mise.toml pins.
check:
    npx --yes --package renovate@{{ renovate_version }} renovate-config-validator --strict --no-global org-inherited-config.json
