.PHONY: all test run lint clean docker-build

all: test

test:
	go test -race ./...

run:
	go run ./cmd/proxy

lint:
	go vet ./...

clean:
	go clean

docker-build:
	docker build -t gocache-proxy:latest .
