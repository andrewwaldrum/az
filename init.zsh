#!/bin/zsh 
# Andrew Waldrum
#

#PROJ_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
# TODO check and set AZ

export PATH=$PATH:$AZ/bin
export PATH=$PATH:$AZ/llmbin  
export PATH=${PATH}:fancy/bin
export PATH=${PATH}:/opt/homebrew/bin

export PYTHONPATH=$PYTHONPATH:$AZ/fancy

# . ${AZ}/complete_ext.zsh
. ${AZ}/prompt.zsh
. ${AZ}/llmconfig/init.zsh

alias ls='ls --color'
#export OLLAMA_API_BASE=http://127.0.0.1:11434
