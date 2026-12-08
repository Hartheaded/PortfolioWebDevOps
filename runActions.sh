#!/bin/bash
setupPython(){
	python3 -m venv .venv
	source .venv/bin/activate
	pip3 install --upgrade pip
	pip3 install selenium
}
setupDebian13(){
	sudo apt update
	sudo apt install -y python python3-venv python3-pip chromium-driver
}
shutDown(){
	deactivate
	docker compose down
}

docker compose up -d 
setupDebian13
setupPython
python3 webtest.py
exit_code=$?
shutDown
exit $exit_code