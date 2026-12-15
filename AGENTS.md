# Agent guidance

<!-- CODEGRAPH_START -->
## CodeGraph

If `.codegraph/` exists at the repository root, use CodeGraph before grep, find, or reading files to locate or understand code. Prefer the `codegraph_explore` MCP tool when available; otherwise run `codegraph explore "<symbols or question>"`. If the directory is absent, skip CodeGraph.
<!-- CODEGRAPH_END -->

## Repository context

This repository contains the deployment files for Murf On-Prem, not `murfctl`, container images, model content, or a license. A Murf-approved deployment and matching signed bundle are needed to actually install it. Match the repository tag and Helm chart version to the bundle; inspect the checked-out files rather than assuming current docs describe an older release. Sources: [overview](https://murf.ai/api/docs/on-premise/overview), [access](https://murf.ai/api/docs/on-premise/access).

- `compose/`: single-host Compose configuration and optional license-server HA overlay. `murfctl` writes the runtime project and `.env`, normally in `/opt/murf`.
- `helm/murf-onprem/`: license-server StatefulSet and Service, worker Deployments, and optional PodMonitor. Worker Services and ingress are not included; the content PVC and worker certificate Secret must be supplied.
- `monitoring/`: Prometheus configuration, alerts, Grafana dashboard and optional monitoring stack.
- `cosign.pub`: published image-signing key. Check authenticity through a trusted channel before relying on it.
- `.agents/skills/`: task-specific instructions for Compose, Kubernetes, and day-two operations. Use the applicable skill for deployment work.

## Deployment invariants

- Confirm target, products and Finch edition, bundle version, GPU capacity, network/license mode and access to required credentials before choosing a deployment procedure. Do not expose API keys, activation codes, private keys or license files in output or commits.
- Verify the signed bundle before loading or mirroring it. From release 2026.12.15, the documented cosign verification also covers image signatures. Stop on verification failure.
- Preserve license-server persistent storage and usage records. Each HA server has its own identity, activation, state and reporting obligations. Do not remove volumes or installations as a routine troubleshooting step.
- Workers communicate with the license server over mTLS. Worker APIs and metrics are plain HTTP; restrict access and provide TLS at an ingress, gateway or load balancer. Metrics require no API key.
- Offline mode requires TPM 2.0/vTPM on each license-server host, offline activation, and periodic manual usage export/license import. Online and Auto have different connectivity and reporting requirements; follow the deployment's provisioned mode.
- Assess changes with local, non-mutating validation first (for example `docker compose config`, `helm lint` and `helm template` when available). Report checks that could not run and do not imply live deployment or GPU inference was tested without evidence.
