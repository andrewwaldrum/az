#!/bin/zsh 
# Andrew Waldrum
#

if [[ -n ${ZSH_VERSION:-} ]]; then
    AZDIR=${${(%):-%x}:A:h}
else
    AZDIR=$(CDPATH= cd -P -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P) || return 1
fi
# TODO check and set AZ

export PATH=$PATH:$AZDIR/bin
# export PATH="$PATH:$AZDIR"

export PATH=${PATH}:/opt/homebrew/bin

# . ${AZDIR}/complete_ext.zsh
. ${AZDIR}/prompt.zsh
source ${AZDIR}/llmconfig/init.zsh
source ${AZDIR}/fancy/init.zsh


function show_path() {
    # print PATH one entry per line

    for entry in $(echo "$PATH" | tr ':' '\n'); do
        echo "$entry"
    done
}

# when sourced take the PATH, sort and remove duplicates
export PATH=$(echo "$PATH" | tr ':' '\n' | awk '!seen[$0]++' | tr '\n' ':')
# show_path
echo_notice "AZDIR" "$AZDIR"
alias ls='ls --color'
#export OLLAMA_API_BASE=http://127.0.0.1:11434
