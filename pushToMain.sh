#!/bin/bash

gitIdentity(){
    if [[ "$(git config --global user.name)" != "homelab agent"  ]]; then
        git config --global user.name "homelab agent"
        git config --global user.email "automation@hartheadedlabs.com"
    fi

}

commandChecker(){
    if [[ $? -ne 0 ]]; then
        exit $?
    fi
}

pushToMain(){
    gitIdentity
    git config pull.rebase true
    git checkout main
    git pull origin main
    git merge origin/testing -X theirs -m "$(git log origin/testing -1)"
    git push
}

pushToMain
commandChecker
exit $?
