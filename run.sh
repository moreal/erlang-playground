#!/bin/bash

erlc -o ebin src/*.erl
erl -noshell -pa ebin -s main "$1" -s init stop
