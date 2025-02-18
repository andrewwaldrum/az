#!/bin/bash

function _cut_after() {
    local _arg=$1
    shift
    cut -d"${_arg}" -f1 
}

_cut_after $@