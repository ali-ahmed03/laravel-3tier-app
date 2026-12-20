# Prometheus & Grafana Monitoring

## Overview

This directory contains a local monitoring stack for the Laravel 3-Tier Task Manager application.

The monitoring stack uses Docker Compose and includes:

- **Prometheus:** Collects and stores monitoring metrics.
- **Grafana:** Visualizes metrics through dashboards.
- **Node Exporter:** Collects host/system metrics.
- **cAdvisor:** Collects Docker container resource metrics.

## Architecture

Prometheus scrapes metrics from three targets:

| Target | Purpose |
|---|---|
| Prometheus | Prometheus server metrics |
| Node Exporter | Host/system metrics |
| cAdvisor | Docker container metrics |

Grafana connects to Prometheus as its data source.

## Configuration

- `docker-compose.yml` — Defines the four monitoring services.
- `prometheus/prometheus.yml` — Configures Prometheus scrape targets.

## Start Monitoring

From the project root, run:

```bash
docker compose -f monitoring/docker-compose.yml up -d
```

Check service status:

```bash
docker compose -f monitoring/docker-compose.yml ps
```

## Access Services

| Service | Local URL |
|---|---|
| Prometheus | http://localhost:9090 |
| Grafana | http://localhost:3000 |
| Node Exporter | http://localhost:9100 |
| cAdvisor | http://localhost:8085 |

## Grafana Dashboard

The saved dashboard is named:

**Laravel 3-Tier Application – System Monitoring**

It includes:

1. Container CPU Usage (%)
2. Container Memory Usage (MB)
3. Monitoring Targets Status

The dashboard uses Prometheus as its data source.

## Useful PromQL Queries

### Monitoring Target Status

```promql
up
```

### Container CPU Usage

```promql
sum by (name) (
  rate(container_cpu_usage_seconds_total[5m])
) * 100
```

### Container Memory Usage (MB)

```promql
sum by (name) (
  container_memory_working_set_bytes
) / 1024 / 1024
```

## Stop Monitoring

```bash
docker compose -f monitoring/docker-compose.yml down
```

To remove monitoring containers and their persistent data volumes:

```bash
docker compose -f monitoring/docker-compose.yml down -v
```

**Warning:** The second command permanently deletes the stored Prometheus and Grafana data.

## Important Notes

- This monitoring stack runs locally and is separate from the AWS production deployment.
- Node Exporter reports metrics from the Docker Desktop Linux environment, not necessarily the physical Windows host.
- cAdvisor provides Docker container-level resource metrics.
- Prometheus and Grafana data are stored in Docker named volumes.
- Monitoring dashboards and metrics are not automatically deployed to AWS.
