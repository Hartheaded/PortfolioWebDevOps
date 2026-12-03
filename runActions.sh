#!/bin/bash
setupPython(){
	python3 -m venv .venv
	source .venv/bin/activate
	pip3 install --upgrade pip
	pip3 install selenium
}
shutDown(){
	deactivate
	docker compose down
}

docker compose up -d 
setupPython
python3 webtest.py
exit_code=$?
shutDown
exit $exit_code