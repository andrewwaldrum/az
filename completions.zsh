#!/bin/zsh

autoload -U compinit; compinit

# create a function to complete the llama command and the model name
function _complete_llama() {
    local cur prev opts
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    opts="serve create show run stop pull push list ps cp rm help"
    if [[ ${cur} == -* ]]; then
        COMPREPLY=($(compgen -W "${opts}" -- ${cur}))
    fi
    _describe 'ollama' opts

}   


_autocomplete1() {

    function _llama_comands() 
    {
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

    local opts=$(_llama_comands)  # Replace this with your autocompletion 
    if [[ ${cur} == -* ]]; then
        for (( i=0; i<${#opts[@]}; i++ )); do
            echo "${opts[i]}"
        done
    fi
    _describe 'ollama' opts
}

_autocomplete2() 
{
    local opts=$(ol_list_models)  # Replace this with your autocompletion 
    if [[ ${cur} == -* ]]; then
        for (( i=0; i<${#opts[@]}; i++ )); do
            echo "${opts[i]}"
        done
    fi
    _describe 'ollama' opts
}

complete _complete_llama ollama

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

