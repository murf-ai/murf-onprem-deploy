# Security policy

## Reporting a vulnerability

Please report security issues in Murf On-Prem, including the files in this repository, by email to **security@murf.ai**. Do not open a public GitHub issue for a vulnerability.

Include the bundle version (for example `2026.12.15`), what you found, and steps to reproduce. We will acknowledge your report and keep you updated while we fix it.

## Supported versions

Fixes ship in new bundles. Use the latest bundle from your deployment's **Download** tab in the Murf API dashboard.

## Verifying images

Murf signs the container images in every bundle from 2026.12.15 with `cosign`. [`cosign.pub`](cosign.pub) in this repository is Murf's image-signing public key; see [README.md](README.md#verify-image-signatures) and [Verify image signatures](https://murf.ai/api/docs/on-premise/security#verify-image-signatures).

For how Murf On-Prem protects your data, see [Security](https://murf.ai/api/docs/on-premise/security).
