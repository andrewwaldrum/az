ls
#!/usr/bin/env bash

function terminal_theme_options()
{
    cd ~/.oh-my-zsh/themes
    ls -1  | cut -d "." -f 1
}


function terminal_theme_set()
{
    ZSH_THEME="${1}"
    source $ZSH/oh-my-zsh.sh
}
