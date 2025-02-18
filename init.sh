#!/bin/bash
#PROJ_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd && echo x)"
PROJ_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

export PATH=${PROJ_DIR}/bin:$PATH
. ${PROJ_DIR}/completions.zsh
function _complete_llama_1() {

    local cur opts
    function _llama_comands() {
    echo "serve     
        create   
        show   
        run   
        stop 
        pull      
        push     
        list   
        ps    
        cp   
        rm   
        help"  

    }
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    opts=(_llama_comands)  # Replace this with your autocompletion options.

    if [[ ${cur} == -* ]]; then
        COMPREPLY=($(compgen -W "${opts[*]}" -- ${cur}))
    fi
}

function _complete_llama_2() {
    local cur opts
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    opts=(ol_list_models)  # Replace this with your autocompletion options.

    if [[ ${cur} == -* ]]; then
        COMPREPLY=($(compgen -W "${opts[*]}" -- ${cur}))
    fi
}

# create a function to complete the llama command 

function _complete_llama() {
    local cur prev opts
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    opts="serve create show run stop pull push list ps cp rm help"
    if [[ ${cur} == -* ]]; then
        COMPREPLY=($(compgen -W "${opts}" -- ${cur}))
    fi
}

#complete -F _complete_llama_1 ollama
#complete -F _complete_llama_2 ollama