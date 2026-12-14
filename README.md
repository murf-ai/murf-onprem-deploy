# Murf On-Prem deployment files

Helm chart, Docker Compose file and monitoring configuration for **Murf On-Prem**: Murf Falcon (Text to Speech) and Finch (Speech to Text) running on your own GPU servers, licensed by a local license server.

These are the same files that ship inside every Murf On-Prem bundle. They are published here so you can review them before installing, track changes between versions, and use them with your own tooling (GitOps, internal Helm repositories, configuration management).

**You still need a bundle.** The container images and the encrypted models come only in the signed bundle, and the license server needs an activation code. Both are in the Murf API dashboard once Murf has approved your access. Start at the [On-Prem overview](https://murf.ai/api/docs/on-premise/overview) and [request access](https://murf.ai/api/docs/on-premise/access).

## Documentation

| Topic | Page |
|---|---|
| Overview | https://murf.ai/api/docs/on-premise/overview |
| Get access | https://murf.ai/api/docs/on-premise/access |
| Install with Docker Compose | https://murf.ai/api/docs/on-premise/install |
| Install on Kubernetes | https://murf.ai/api/docs/on-premise/kubernetes |
| Monitoring | https://murf.ai/api/docs/on-premise/monitoring |
| Release notes | https://murf.ai/api/docs/on-premise/release-notes |

## Contents

| Path | What it is | Where it is in the bundle |
|---|---|---|
| [`helm/murf-onprem/`](helm/murf-onprem) | Helm chart: license server StatefulSet, Falcon and Finch worker Deployments, optional `PodMonitor` | `helm/murf-onprem/` |
| [`compose/docker-compose.yml`](compose/docker-compose.yml) | Docker Compose project for a single GPU host | Written to `/opt/murf/docker-compose.yml` by `murfctl install` |
| [`monitoring/`](monitoring) | Prometheus scrape config, alert rules, Grafana dashboard, optional Prometheus and Grafana Compose file | `monitoring/` |

## Images

Images are not pulled from a public registry. `murfctl load` imports them from the bundle with local names and the bundle version as the tag:

```text
murf/lls:2026.12.14
murf/falcon-worker:2026.12.14
murf/finch-worker:2026.12.14
```

- **Docker Compose:** `murfctl install` and `murfctl load` set `LLS_IMAGE`, `FALCON_IMAGE` and `FINCH_IMAGE` in `/opt/murf/.env` to these names.
- **Kubernetes:** push the images to your registry with `./bin/murfctl mirror -registry registry.example.com/murf .` and install with `--set images.registry=registry.example.com/murf`, or import them on every node with `sudo ./bin/murfctl load -runtime containerd .` and install with `--set images.pullPolicy=Never`. The chart's default tags match its version.

## Helm repository

```bash
helm repo add murf https://murf-ai.github.io/murf-onprem-deploy
helm repo update
helm search repo murf
helm install murf murf/murf-onprem --version 2026.12.14 \
  --set images.registry=registry.example.com/murf \
  --set workers.falcon.enabled=true \
  --set workers.finch.enabled=true
```

Use the chart version that matches your bundle. See [Install on Kubernetes](https://murf.ai/api/docs/on-premise/kubernetes) for the content volume, activation and worker certificates.

## Versioning

Tags match bundle versions (`2026.12.14` is the files in bundle 2026.12.14). The chart's `version` and `appVersion` are the bundle version too. Check out the tag of the bundle you run:

```bash
git clone --branch 2026.12.14 https://github.com/murf-ai/murf-onprem-deploy.git
```

What changed in each version: [CHANGELOG.md](CHANGELOG.md) and the [release notes](https://murf.ai/api/docs/on-premise/release-notes).

## Support and security

Questions about installing or running Murf On-Prem: support@murf.ai. To report a vulnerability, see [SECURITY.md](SECURITY.md).

## License

The files in this repository are licensed under the [Apache License 2.0](LICENSE). Murf On-Prem software, images and models are licensed separately under your agreement with Murf.
