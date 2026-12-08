if test -f "$HOME/.cargo/env.fish"
  source "$HOME/.cargo/env.fish"
end

if status is-interactive
  if command -q lsd
    alias ls=lsd
    alias sl=lsd
    alias l='lsd -l'
    alias la='lsd -a'
    alias lla='lsd -la'
    alias lt='lsd --tree'
  end
  if command -q zoxide
    zoxide init fish --cmd cd | source
  end
  if command -q dust
    alias du=dust
  end
  if command -q navi
    navi widget fish | source
  end
end
