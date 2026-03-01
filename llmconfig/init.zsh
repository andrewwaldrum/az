#!/bin/zsh 
# Andrew Waldrum
#

LLMDIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

export PATH=$PATH:$AZ/$LLMDIR

export OLLAMA_API_BASE=http://127.0.0.1:11434
