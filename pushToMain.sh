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
    git fetch origin
    git checkout testing

    git checkout main
    git merge origin/main

    git merge -X theirs testing
    git push origin main
}

pushToMain
commandChecker
exit $?
