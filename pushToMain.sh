#!/bin/bash

gitIdentity(){
    if [[ "$(git config --global user.name)" != "homelab agent"  ]]; then
        git config --global user.name "homelab agent"
        git config --global user.email "automation@hartheadedlabs.com"
    fi
}

stageChanges(){
    git add .
    git commit -m "$(git log -1)"
}

commandChecker(){
    if [[ $? -ne 0 ]]; then
        exit $?
    fi
}

pushToMain(){
    gitIdentity
    stageChanges
    git checkout testing
    git pull origin testing
    git checkout main
    git pull origin main
    git merge testing --rebase
    git push origin main
}

pushToMain
commandChecker
exit $?
