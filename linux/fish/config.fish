####################################################################################
# - ENV VARS -
####################################################################################

# GLOBAL VARS
set -gx PROFILE $HOME/.config/fish/config.fish
set -gx EDITOR nvim
set -gx VCPKG_ROOT $HOME/Programs/vcpkg
set -gx RUST_BACKTRACE full
set -gx CONDA_FZF_BACKEND "mamba"

# Windows-related variables
set WIN_ROOT /media/bogdan/Windows
set WIN_HOME "$WIN_ROOT/Users/fqb25107"
set STRATH "$WIN_HOME/OneDrive - University of Strathclyde"

# LOCAL VARS
set CONDA_ROOT $HOME/Programs/miniconda3
set FISH_CONFIG_DIR $HOME/.config/fish

# DEFAULT NVIM CONFIG
set -gx NVIM_APPNAME lazyvim

# PATH
fish_add_path $HOME/.local/bin
fish_add_path $VCPKG_ROOT
fish_add_path $HOME/.cargo/bin
fish_add_path /opt/thinlinc/bin

####################################################################################
# - CODING ENVS -
####################################################################################

# ------------------------------------ CONDA ------------------------------------- #

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
# if test -f $CONDA_ROOT/bin/conda
#     eval $CONDA_ROOT/bin/conda "shell.fish" "hook" $argv | source
# else
#     if test -f "$CONDA_ROOT/etc/fish/conf.d/conda.fish"
#         . "$CONDA_ROOT/etc/fish/conf.d/conda.fish"
#     else
#         set -x PATH "$CONDA_ROOT/bin" $PATH
#     end
# end
# <<< conda initialize <<<

# ---------------------------------- - MAMBA - ----------------------------------- #

# >>> mamba initialize >>>
# !! Contents within this block are managed by 'mamba shell init' !!
set -gx MAMBA_EXE "$CONDA_ROOT/bin/mamba"
set -gx MAMBA_ROOT_PREFIX "$CONDA_ROOT"
$MAMBA_EXE shell hook --shell fish --root-prefix $MAMBA_ROOT_PREFIX | source
# <<< mamba initialize <<<

# ------------------------------------ MATLAB ------------------------------------ #

# set -x LD_LIBRARY_PATH \
#     /usr/local/MATLAB/MATLAB_Runtime/R2024b/runtime/glnxa64 \
#     /usr/local/MATLAB/MATLAB_Runtime/R2024b/bin/glnxa64 \
#     /usr/local/MATLAB/MATLAB_Runtime/R2024b/sys/os/glnxa64 \
#     /usr/local/MATLAB/MATLAB_Runtime/R2024b/extern/bin/glnxa64 \
#     /usr/local/MATLAB/MATLAB_Runtime/R2024b/sys/opengl/lib/glnxa64 \
#     $LD_LIBRARY_PATH

# ----------------------------------- LUAROCKS ----------------------------------- #

eval (luarocks --lua-version 5.1 path)

####################################################################################
# - ALIASES -
####################################################################################

alias matlab="matlab -softwareopengl"
alias imatlab="matlab -nodisplay"
alias doom="~/.config/emacs/bin/doom"

# Declare aliases only for interactive sells
if status is-interactive
    # alias ls="lsd -l"
    # alias la="lsd -la"
    # alias tree="lsd --tree"
    alias ls="eza -lh --icons --git --color=always"
    alias la="eza -lha --icons --git --color=always"
    alias tree="eza --tree --level=2 --icons --git --color=always"
    alias CopyCl="fish_clipboard_copy"
    alias PasteCl="fish_clipboard_paste"
end

alias lazyvim="NVIM_APPNAME=lazyvim nvim"
alias astronvim="NVIM_APPNAME=astronvim nvim"
alias nvm="NVIM_APPNAME='' nvim"

####################################################################################
# - ABBRVS -
####################################################################################

# ------------------------------------- GIT -------------------------------------- #

abbr -a lzg lazygit
abbr -a gst "git status"
abbr -a ga "git add"
abbr -a gcm "git commit"
abbr -a gca "git commit --amend"
abbr -a gpl "git pull"
abbr -a gps "git push"
abbr -a gco "git checkout"
abbr -a gsw "git switch"
abbr -a gb "git branch"
abbr -a gd "git diff"
abbr -a glg "git log --oneline --graph --decorate"

# ------------------------------------ MATLAB ------------------------------------ #

abbr -a matexe "matlab -nodisplay -r"

####################################################################################
# - MISC -
####################################################################################

# ------------------------------------ ZOXIDE ------------------------------------ #

zoxide init fish --cmd=cd | source

# --------------------------------- KEYBINDINGS ---------------------------------- #

source ~/.config/fish/scripts/custom_vi_config.fish
set fish_key_bindings fish_user_key_bindings

# ------------------------------------ THEME ------------------------------------- #

fish_config theme choose "Catppuccin Frappe"

####################################################################################
# - END -
####################################################################################
