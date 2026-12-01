# conda-fzf - Interactively select and activate a Conda environment using fzf.
#
# Supports Conda, Mamba, and Micromamba via the CONDA_FZF_BACKEND variable.
# Defaults to Conda if the variable is unset or invalid.
#
# Copyright (c) 2026 Bogdan Pricope.
# SPDX-License-Identifier: BSD-3-Clause

function conda-fzf --description "Select and activate a conda env via fzf."

  # Backend: environment variable > conda
  set -l backend conda
  set -l header_lines 0

  if contains -- "$CONDA_FZF_BACKEND" mamba micromamba
      set backend $CONDA_FZF_BACKEND
  end

  if contains -- "$backend" mamba micromamba
      set header_lines 2
  end

  # Get raw env list
  set raw ($backend env list)

  # Remove comment lines and bland lines
  set table (printf "%s\n" $raw | sed '/^#/d;/^$/d')

  # Add deactivate option
  set -a table ""
  set -a table "  ** DEACTIVATE **"

  # Feed to fzf, skip header automatically
  set selection (
    printf "%s\n" $table | fzf \
      --prompt="$backend env> " \
      --header-lines=$header_lines \
      --layout=reverse \
      --ansi \
      --cycle
  )

  # If nothing is selected, bail
  test -z "$selection"; and return

  # Check if deactivate was selected
  if string match -q "  ** DEACTIVATE **" $selection
    $backend deactivate
    commandline -f repaint
    return
  end

  # Ectract env name (first column)
  set env (string split -f1 ' ' (string trim $selection))

  # Skip re-activating the current env
  if set -q CONDA_DEFAULT_ENV; and test "$env" = "$CONDA_DEFAULT_ENV"
    return
  end

  # Activate
  $backend deactivate; and $backend activate $env
  commandline -f repaint
end
