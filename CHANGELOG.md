# Changelog

Each tag in this repository matches a Murf On-Prem bundle version. The full release notes for every bundle are at https://murf.ai/api/docs/on-premise/release-notes.

## 2026.12.14

First public release of the deployment files, as shipped in bundle 2026.12.14:

- Prometheus metrics wiring: license server metrics port 9464 in the Compose file and the Helm chart, `prometheus.io/*` pod annotations, optional `PodMonitor` (`metrics.podMonitor.enabled`).
- `monitoring/`: Prometheus scrape config, example alert rules, Grafana dashboard, optional Prometheus and Grafana Compose file.
- Worker startup, readiness and liveness probes in the Helm chart; worker self-restart health check in the Compose file.
