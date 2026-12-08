if test -d $HOME/.local/bin
    fish_add_path -ga $HOME/.local/bin
end

set -gx SSH_KEY_PATH $HOME/.ssh/rsa_id
set -gx MENUCONFIG_STYLE monochrome

if status is-interactive
    set -g fish_greeting
    set -g fish_emoji_width 1

    function ssh --wraps=/usr/bin/ssh --description 'ssh with xterm-256color'
        TERM=xterm-256color /usr/bin/ssh $argv
    end

    abbr -a :q exit
    abbr -a :Q exit
    abbr -a kubectl 'minikube kubectl --'
    abbr -a bcmake 'cmake -B build .; make -C build -j8'
end
