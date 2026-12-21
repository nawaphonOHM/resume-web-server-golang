.DEFAULT_GOAL := help

.PHONY: help build clean test lint

help:
	@printf '%s\n' \
		'Usage: make <target>' \
		'' \
		'Targets:' \
		'  help   Show this help message' \
		'  build  Build the server binary at bin/server' \
		'  clean  Remove the generated bin/server binary' \
		'  test   Run race-enabled Go tests' \
		'  lint   Run golangci-lint'

build:
	mkdir -p bin
	go build -o bin/server .

clean:
	rm -f bin/server

test:
	go test -race -v ./...

lint:
	golangci-lint run ./...
