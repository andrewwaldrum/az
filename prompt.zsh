#!/bin/zsh 
# Andrew Waldrum
#
#
#
autoload -Uz vcs_info
autoload -U colors && colors

# Standard ANSI colors
BLACK="%F{black}"
RED="%F{red}"
GREEN="%F{green}"
YELLOW="%F{yellow}"
BLUE="%F{blue}"
MAGENTA="%F{magenta}"
CYAN="%F{cyan}"
WHITE="%F{white}"

# Bright variants
BRIGHT_BLACK="%F{brightblack}"
BRIGHT_RED="%F{brightred}"
BRIGHT_GREEN="%F{brightgreen}"
BRIGHT_YELLOW="%F{brightyellow}"
BRIGHT_BLUE="%F{brightblue}"
BRIGHT_MAGENTA="%F{brightmagenta}"
BRIGHT_CYAN="%F{brightcyan}"
BRIGHT_WHITE="%F{brightwhite}"

BRIGHT_RED="%F{196}"
BRIGHT_BLUE="%F{39}"
BRIGHT_YELLOW=$'%F{226}'

# Reset
RESET="%f"


# Color setup
WHITE="%F{white}"
RESET="%f"

USER_COLOR="%F{magenta}"
HOST_COLOR="%F{green}"
PATH_COLOR="%F{red}"
#RET_COLOR="%F{red}"
GIT_COLOR="%F{green}"
BRACKET_COLOR="%F{green}"

# Enable git branch detection
precmd() {
  vcs_info
}

# Enable return status capture
function ret_status {
    ret_val=$?
    RET_COLOR="%F{green}"

    if [[ $ret_val -ne 0 ]];
    then
        RET_COLOR="%F{red}"
    fi
    echo "${BRACKET_COLOR}[${RET_COLOR}$ret_val${BRACKET_COLOR}]"
    return $ret_val
}
# Prompt
setopt PROMPT_SUBST
PS1='${USER_COLOR}%n${WHITE}@${HOST_COLOR}%m${WHITE}:${PATH_COLOR}%~$(ret_status)${WHITE}[${GIT_COLOR}${vcs_info_msg_0_}${WHITE}]
$ '

