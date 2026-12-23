# .bashrc

# Source global definitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc

alias zon='export HTTP_PROXY="http://zscaler-proxy.f1.local:9400/"; export HTTPS_PROXY="http://zscaler-proxy.f1.local:9400/"; export NO_PROXY="localhost,127.0.0.1,f1.local,.f1.local,10.0.0.0/8,172.16.0.0/12,192.168.0.0/16"; export http_proxy="$HTTP_PROXY"; export https_proxy="$HTTPS_PROXY"; export no_proxy="$NO_PROXY"; echo "Proxy environment variables set."'
alias zoff='unset HTTP_PROXY HTTPS_PROXY NO_PROXY http_proxy https_proxy no_proxy; echo "Proxy environment variables cleared."'

