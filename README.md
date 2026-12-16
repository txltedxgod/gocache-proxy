# gocache-proxy

[English](README.md) · [Українська](README.uk.md)

An HTTP caching reverse proxy in **Go** that caches `2xx` `GET` and `HEAD` upstream responses in an in-memory LRU cache with TTL expiration and exposes Prometheus metrics.

---

## Architecture

- **LRU Cache (`pkg/cache`)**: Thread-safe in-memory LRU cache protected by `sync.RWMutex` with per-entry TTL expiration.
- **Reverse Proxy (`pkg/proxy`)**: Keys cache entries by `r.Method + ":" + r.URL.RequestURI()`, serves `X-Cache: HIT` / `MISS` headers, and forwards non-cacheable methods directly to upstream.
- **Observability (`pkg/metrics`)**: Exposes `/healthz` and `/metrics` (`gocache_proxy_cache_hits_total`, `gocache_proxy_cache_misses_total`, `gocache_proxy_upstream_latency_seconds`).

## Quick Start

```bash
go run cmd/proxy/main.go -listen=:8080 -upstream=http://localhost:8000 -capacity=5000 -ttl=60s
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
