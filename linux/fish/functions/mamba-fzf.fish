function mamba-fzf --description "Select and activate a mamba env via fzf."
  # Get raw env list
  set raw (mamba env list)

  # Remove comment lines and bland lines
  set table (printf "%s\n" $raw | sed '/^#/d;/^$/d')

  # Add deactivate option
  set -a table ""
  set -a table "  ** DEACTIVATE **"

  # Feed to fzf, skip header automatically
  set selection (
    printf "%s\n" $table | fzf \
      --prompt="mamba env> " \
      --header-lines=2 \
      --layout=reverse \
      --ansi \
      --cycle
  )

  # If nothing is selected, bail
  test -z "$selection"; and return

  # Check if deactivate was selected
  if string match -q "  ** DEACTIVATE **" $selection
    mamba deactivate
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
  mamba deactivate; and mamba activate $env
  commandline -f repaint
end
