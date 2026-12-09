#!/bin/bash

gitIdentity(){
    if [[ "$(git config --global user.name)" != "homelab agent"  ]]; then
        git config --global user.name "homelab agent"
        git config --global user.email "automation@hartheadedlabs.com"
    fi

}

pushToMain(){
    gitIdentity
    git fetch origin
    git push origin origin/testing:origin/main
}

pushToMain
exit $?
