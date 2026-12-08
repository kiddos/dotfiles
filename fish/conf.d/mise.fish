if test -x "$HOME/.local/bin/mise"
  if status is-interactive
    $HOME/.local/bin/mise activate fish | source
  else if test -d "$HOME/.local/share/mise/shims"
    fish_add_path -g "$HOME/.local/share/mise/shims"
  end
end
