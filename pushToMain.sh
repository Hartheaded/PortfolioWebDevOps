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
    git merge -X theirs origin/testing --allow-unrelated-histories --ff-only
}

pushToMain
exit $?
