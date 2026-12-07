#!/bin/sh
pip-compile --upgrade requirements.in && pip-sync requirements.txt
