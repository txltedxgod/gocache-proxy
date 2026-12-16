# gocache-proxy

[English](README.md) · [Українська](README.uk.md)

Кешуючий зворотний HTTP-проксі на **Go**, який зберігає `2xx` відповіді `GET` і `HEAD` у пам’яті (LRU-кеш із TTL) та експортує метрики Prometheus.

---

## Архітектура

- **LRU-кеш (`pkg/cache`)**: Потокобезпечний LRU-кеш у пам’яті на базі `sync.RWMutex` із часом життя записів (TTL).
- **Зворотний проксі (`pkg/proxy`)**: Формує ключ кешу з `r.Method + ":" + r.URL.RequestURI()`, додає заголовок `X-Cache: HIT` або `MISS` і проксіює інші методи напряму до upstream.
- **Моніторинг (`pkg/metrics`)**: Надає `/healthz` та `/metrics` (`gocache_proxy_cache_hits_total`, `gocache_proxy_cache_misses_total`, `gocache_proxy_upstream_latency_seconds`).

## Швидкий старт

```bash
go run cmd/proxy/main.go -listen=:8080 -upstream=http://localhost:8000 -capacity=5000 -ttl=60s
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
