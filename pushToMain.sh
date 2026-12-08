#!/bin/bash

gitIdentity(){
    if [[ "$(git config --global user.name)" != "homelab agent"  ]]; then
        git config --global user.name "homelab agent"
        git config --global user.email "automation@hartheadedlabs.com"
    fi

}

pushToMain(){
    gitIdentity
    git checkout main
    git pull origin main
    git config pull.rebase true
    git pull origin testing
    git commit -a -m "$(git log origin/testing -1)"
    git push
}

pushToMain
exit $?
