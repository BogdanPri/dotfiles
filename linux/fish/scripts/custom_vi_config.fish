####################################################################################
# - VARIABLES -
####################################################################################

set -g __jk_last_j_time 0

####################################################################################
# - FUNCTIONS -
####################################################################################

function __jk_insert_j
  commandline -i j
  set -g __jk_last_j_time (date +%s%3N) # Milliseconds since epoch
end

function __jk_handle_k
  set current_time (date +%s%3N)
  set time_diff (math $current_time - $__jk_last_j_time)

  if test $time_diff -le 250
    # Within time window: trigger escape
    commandline -f backward-delete-char # Delete the 'j'
    commandline -f end-of-line
    set fish_bind_mode default
    commandline -f force-repaint
    set -g __jk_last_j_time 0
  else
    # Outside time window - just insert 'k'
    commandline -i k
  end
end

####################################################################################
# - END -
####################################################################################
