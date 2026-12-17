# gocache-proxy

[English](README.md) · [Українська](README.uk.md)

[![CI](https://github.com/txltedxgod/gocache-proxy/actions/workflows/ci.yml/badge.svg)](https://github.com/txltedxgod/gocache-proxy/actions/workflows/ci.yml)
![License: MIT](https://img.shields.io/badge/License-MIT-3DA639.svg)

An HTTP caching reverse proxy in **Go** that caches `2xx` `GET` and `HEAD` upstream responses in an in-memory LRU cache with TTL expiration and exposes Prometheus metrics.

## Highlights

- **Focused Go codebase** — structured around `CONTRIBUTING.md`.
- **Automated verification** — includes local checks and GitHub Actions CI.

---

## Architecture

```mermaid
flowchart LR
    IN[Client / Targets] --> CORE[Core Go Packages]
    CORE --> OUT[Metrics / Output]
```

## Project layout

```text
CONTRIBUTING.md
Dockerfile
Makefile
SECURITY.md
cmd/ (proxy)
docker-compose.yml
go.mod
go.sum
pkg/ (cache, metrics, proxy)
```

## Quick start

```bash
go build ./...
```

### Docker Compose

```bash
docker compose up --build
```

## Testing

```bash
go vet ./...
go test -v -race ./...
```

## License

[MIT](LICENSE)
