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
| High availability | https://murf.ai/api/docs/on-premise/operations#high-availability-optional |
| Verify image signatures | https://murf.ai/api/docs/on-premise/security#verify-image-signatures |

## Contents

| Path | What it is | Where it is in the bundle |
|---|---|---|
| [`helm/murf-onprem/`](helm/murf-onprem) | Helm chart: license server StatefulSet, Falcon and Finch worker Deployments, optional `PodMonitor` | `helm/murf-onprem/` |
| [`compose/docker-compose.yml`](compose/docker-compose.yml) | Docker Compose project for a single GPU host | Written to `/opt/murf/docker-compose.yml` by `murfctl install` |
| [`compose/docker-compose.ha.yml`](compose/docker-compose.ha.yml) | Optional second license server (high availability) | Written by `murfctl ha enable` |
| [`monitoring/`](monitoring) | Prometheus scrape config, alert rules, Grafana dashboard, optional Prometheus and Grafana Compose file | `monitoring/` |
| [`cosign.pub`](cosign.pub) | Murf's image-signing public key | `security/cosign.pub` |

## Images

Images are not pulled from a public registry. `murfctl load` imports them from the bundle with local names and the bundle version as the tag:

```text
murf/lls:2026.12.15
murf/falcon-worker:2026.12.15
murf/finch-worker:2026.12.15
```

- **Docker Compose:** `murfctl install` and `murfctl load` set `LLS_IMAGE`, `FALCON_IMAGE` and `FINCH_IMAGE` in `/opt/murf/.env` to these names.
- **Kubernetes:** push the images to your registry with `./bin/murfctl mirror -registry registry.example.com/murf .` and install with `--set images.registry=registry.example.com/murf`, or import them on every node with `sudo ./bin/murfctl load -runtime containerd .` and install with `--set images.pullPolicy=Never`. The chart's default tags match its version.

## Verify image signatures

Murf signs the bundle's container images with `cosign` (bundles from 2026.12.15). Compare the bundle's `security/cosign.pub` with [`cosign.pub`](cosign.pub) here, then (cosign 2.x or 3.x; the signatures are not in a public transparency log, so offline sites can check them):

```bash
# Murf's signature over every file of the bundle, plus the image signatures
./bin/murfctl verify -cosign-key cosign.pub .

# The same with cosign and standard tools
cosign verify-blob --key cosign.pub --insecure-ignore-tlog=true \
  --signature SHA256SUMS.cosign.sig SHA256SUMS
sha256sum -c SHA256SUMS

# Images in your registry, after ./bin/murfctl mirror (it pushes each image with its signature)
cosign verify --key cosign.pub --insecure-ignore-tlog=true \
  registry.example.com/murf/falcon-worker:2026.12.15
```

## High availability

Optional: run a second license server so workers keep serving when one fails. Docker Compose: `murfctl ha enable` adds [`compose/docker-compose.ha.yml`](compose/docker-compose.ha.yml). Kubernetes: `--set lls.ha.enabled=true`. Each license server needs its own activation code. See [High availability](https://murf.ai/api/docs/on-premise/operations#high-availability-optional).

## Helm repository

```bash
helm repo add murf https://murf-ai.github.io/murf-onprem-deploy
helm repo update
helm search repo murf
helm install murf murf/murf-onprem --version 2026.12.15 \
  --set images.registry=registry.example.com/murf \
  --set workers.falcon.enabled=true \
  --set workers.finch.enabled=true
```

Use the chart version that matches your bundle. See [Install on Kubernetes](https://murf.ai/api/docs/on-premise/kubernetes) for the content volume, activation and worker certificates.

## Versioning

Tags match bundle versions (`2026.12.15` is the files in bundle 2026.12.15). The chart's `version` and `appVersion` are the bundle version too. Check out the tag of the bundle you run:

```bash
git clone --branch 2026.12.15 https://github.com/murf-ai/murf-onprem-deploy.git
```

Versions: [CHANGELOG.md](CHANGELOG.md).

## Support and security

Questions about installing or running Murf On-Prem: support@murf.ai. To report a vulnerability, email security@murf.ai; see [SECURITY.md](SECURITY.md).

## License

The files in this repository are licensed under the [Apache License 2.0](LICENSE). Murf On-Prem software, images and models are licensed separately under your agreement with Murf.
