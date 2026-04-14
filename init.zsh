#!/bin/zsh 
# Andrew Waldrum
#

#PROJ_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
# TODO check and set AZ

export PATH=$PATH:$AZ/bin
export PATH=$PATH:$AZ/llmbin  

export PATH=${PATH}:/opt/homebrew/bin

# . ${AZ}/complete_ext.zsh
. ${AZ}/prompt.zsh
. ${AZ}/llmconfig/init.zsh


#export OLLAMA_API_BASE=http://127.0.0.1:11434
