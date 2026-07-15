# Tor Proxy Helm Chart

SOCKS5-прокси на [Tor](https://www.torproject.org), упакованный в Helm-чарт для Kubernetes.

OCI-репозиторий: `oci://ghcr.io/gvpaleev/tor-proxy`
Образ: [`docker.io/gvpaleevkz/tor-proxy`](https://hub.docker.com/repository/docker/gvpaleevkz/tor-proxy/general)

## Быстрая установка из OCI

```bash
helm upgrade --install tor-proxy oci://ghcr.io/gvpaleev/tor-proxy
```

## Локальная установка

```bash
helm upgrade --install tor-proxy ./chart
```

## Чейнинг через xray-proxy

```bash
helm upgrade --install tor-proxy oci://ghcr.io/gvpaleev/tor-proxy \
  --set tor.socks5Proxy=xray-proxy:1080
```

## Установка с NodePort (внешний доступ)

```bash
helm upgrade --install tor-proxy oci://ghcr.io/gvpaleev/tor-proxy \
  --set service.type=NodePort \
  --set service.nodePort=31080
```

## Проверка

```bash
kubectl port-forward svc/tor-proxy 9050:9050
curl -x socks5h://127.0.0.1:9050 https://httpbin.org/ip
```

## Artifact Hub

В Artifact Hub добавить как OCI-репозиторий:
`oci://ghcr.io/gvpaleev/tor-proxy`

## Параметры

### Image

| Параметр            | По умолчанию                           | Описание                 |
|---------------------|----------------------------------------|--------------------------|
| `image.repository`  | `docker.io/gvpaleevkz/tor-proxy`       | Docker-образ             |
| `image.tag`         | `""` (appVersion чарта)                | Тег образа               |
| `image.pullPolicy`  | `Always`                               | Политика загрузки образа |

### Tor

| Параметр                  | По умолчанию       | Описание                                    |
|---------------------------|--------------------|---------------------------------------------|
| `tor.socksPort`           | `9050`             | Порт SOCKS5                                 |
| `tor.controlPort`         | `9051`             | Порт ControlPort                            |
| `tor.dataDirectory`       | `/var/lib/tor`     | Директория данных Tor                       |
| `tor.logLevel`            | `notice`           | Уровень логирования                         |
| `tor.socks5Proxy`         | `""`               | Upstream SOCKS5 (напр. `xray-proxy:1080`)   |

### Service

| Параметр              | По умолчанию | Описание                  |
|-----------------------|--------------|---------------------------|
| `service.type`        | `ClusterIP`  | Тип сервиса               |
| `service.port`        | `9050`       | Порт SOCKS5               |
| `service.nodePort`    | `""`         | Фиксированный NodePort    |

### Resources

| Параметр                    | По умолчанию | Описание          |
|-----------------------------|--------------|-------------------|
| `resources.requests.cpu`    | `10m`        | CPU request       |
| `resources.requests.memory` | `32Mi`       | Memory request    |
| `resources.limits.memory`   | `128Mi`      | Memory limit      |

## Лицензия

MIT
