#!/bin/bash
setupPython(){
	python3 -m venv .venv
	source .venv/bin/activate
	pip3 install --upgrade pip
	pip3 install selenium dotenv
	sudo apt install -y chromium-driver
	echo -e "WEB_PORT=8888\nWEB_PORT_SSL=8889" > .env
}
setupDebian13(){
	sudo apt update
	sudo apt install -y python3 python3-venv python3-pip
}
shutDown(){
	deactivate
	docker compose down
}

setupDebian13
setupPython
docker compose up -d 
python3 webtest.py
exit_code=$?
shutDown
exit $exit_code