#!/usr/bin/env bash
# init.sh - put the az bin directory on PATH for bash.
# AZ initialization script
#   source init.sh

if [[ -n ${ZSH_VERSION:-} ]]; 
then
    # This is the Zsh-specific way to get the directory of the current script.  
    AZ_DIR=${${(%):-%x}:A:h}
else
    # This is the Bash-specific way to get the directory of the current script.  
    AZ_DIR=$(CDPATH= cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || return 1
fi

source "$AZ_DIR/init.zsh"

