#!/usr/bin/env bash

# conda-fzf - Interactively select and activate a Conda environment using fzf.
#
# Supports Conda, Mamba, and Micromamba via the CONDA_FZF_BACKEND variable.
# Defaults to Conda if the variable is unset or invalid.
#
# Copyright (c) 2026 Bogdan Pricope.
# SPDX-License-Identifier: BSD-3-Clause

conda-fzf() {

  # Backend: environment variable > conda
  local backend="${CONDA_FZF_BACKEND:-conda}"
  local header_lines=0

  # Validate backend
  case "$backend" in
      conda|mamba|micromamba) ;;
      *) backend="conda" ;;
  esac

  if [[ "$backend" == "mamba" || "$backend" == "micromamba" ]]; then
      header_lines=2
  fi

  # Get raw env list
  local raw
  raw=$("$backend" env list) || return

  # Remove comment lines and blank lines
  local table
  table=$(printf '%s\n' "$raw" | sed '/^#/d;/^[[:space:]]*$/d')

  # Add deactivate option
  table+=$'\n\n  ** DEACTIVATE **'

  # Feed to fzf, skip header lines
  local selection
  selection=$(printf '%s\n' "$table" | fzf \
      --prompt="$backend env> " \
      --header-lines="$header_lines" \
      --layout=reverse \
      --ansi \
      --cycle
  ) || return

  # If nothing is selected, bail
  [[ -z "$selection" ]] && return

  # Check if deactivate was selected
  if [[ "$selection" == "  ** DEACTIVATE **" ]]; then
      "$backend" deactivate
      return
  fi

  # Extract env name (first column)
  local env
  env=$(awk '{print $1}' <<< "$selection")

  # Skip re-activating the current env
  if [[ "$env" == "$CONDA_DEFAULT_ENV" ]]; then
      return
  fi

  # Activate
  "$backend" activate "$env"
}
