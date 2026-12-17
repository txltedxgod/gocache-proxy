# gocache-proxy

[English](README.md) · [Українська](README.uk.md)

[![CI](https://github.com/txltedxgod/gocache-proxy/actions/workflows/ci.yml/badge.svg)](https://github.com/txltedxgod/gocache-proxy/actions/workflows/ci.yml)
![License: MIT](https://img.shields.io/badge/License-MIT-3DA639.svg)

Кешуючий зворотний HTTP-проксі на **Go**, який зберігає `2xx` відповіді `GET` і `HEAD` у пам’яті (LRU-кеш із TTL) та експортує метрики Prometheus.

## Ключові особливості

- **Чітка структура на Go** — основні компоненти зосереджені в `CONTRIBUTING.md`.
- **Автоматична перевірка** — локальні тести та GitHub Actions CI.

---

## Архітектура

```mermaid
flowchart LR
    IN[Клієнт / Цілі] --> CORE[Основні пакети Go]
    CORE --> OUT[Метрики / Вивід]
```

## Структура проєкту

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

## Швидкий старт

```bash
go build ./...
```

### Docker Compose

```bash
docker compose up --build
```

## Тестування

```bash
go vet ./...
go test -v -race ./...
```

## Ліцензія

[MIT](LICENSE)
