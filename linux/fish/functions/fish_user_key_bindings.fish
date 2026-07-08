function fish_user_key_bindings
  fish_vi_key_bindings
  bind -M insert j __jk_insert_j
  bind -M insert k __jk_handle_k
  bind -M insert \ce mamba-fzf
  bind -M default \ce mamba-fzf
end
