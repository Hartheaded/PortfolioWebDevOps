#!/bin/bash

gitIdentity(){
    if [[ "$(git config --global user.name)" != "homelab agent"  ]]; then
        git config --global user.name "homelab agent"
        git config --global user.email "automation@hartheadedlabs.com"
    fi

}

pushToMain(){
    gitIdentity
    git push origin testing:main
}

pushToMain
exit $?
