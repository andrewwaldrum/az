#!/usr/bin/env bash
# functions.bash - shell helpers for choosing an oh-my-zsh theme.
#
#   source functions.bash
#   terminal_theme_options
#   terminal_theme_set robbyrussell

function terminal_theme_options()
{
    ls -1 "$HOME/.oh-my-zsh/themes" | cut -d . -f 1
}

function terminal_theme_set()
{
    local _theme="$1"
    if [[ -z "$_theme" ]]; then
        echo "terminal_theme_set: no theme given" >&2
        return 1
    fi
    ZSH_THEME="$_theme"
    source "$ZSH/oh-my-zsh.sh"
}
