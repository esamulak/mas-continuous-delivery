# mas-continuous-delivery

## What it is

CI/CD and Kubernetes configuration for deploying the whole MAS application to a single Azure AKS cluster.

## Tech stack

- Azure AKS (Free tier), one cluster
- Helm
- Envoy Gateway (Gateway API)
- cert-manager with Let's Encrypt
- External Secrets Operator with Azure Key Vault
- RabbitMQ Cluster Operator
- GitHub Actions
- GitHub Container Registry

## Project structure

```
cluster/                                  # installed once per cluster: add-ons, gateway, secret store
charts/
├── mas-service/                          # Helm chart of every Spring Boot application
└── mas-autotests/                        # Helm chart of the mas-autotests Job
environments/
├── dev/                                  # manual testing, no mas-autotests
├── stage/                                # mas-autotests with WireMock
└── prod/                                 # production
.github/workflows/                        # GitHub Actions
```

## Code style

- Keep everything cloud-agnostic plain Kubernetes; Azure appears only in `cluster/secret-store.yaml`.
- Run external systems (RabbitMQ, WireMock) in the cluster, not as cloud services.
- Keep secrets in Azure Key Vault; never commit secrets.
- Put defaults in charts; put only differences in `environments/<env>/`.
- One file per component in `environments/<env>/`, named after the component, the same in every environment.
- Put everything that must survive deleting an environment in `cluster/`.
- DEV and STAGE are created from scratch and deleted; never both at once. PROD is updated with a rolling update.
- Prefer free and open source solutions and the cheapest sufficient Azure resources.
- Prefer the simplest solution that works.

## Workflow

Stop at every step for approval.

1. Propose the solution of the next step.
2. After approval, implement it.
3. Propose a commit message; after approval, commit.
4. Add every repeating pattern to this file.

## Git

- Commit messages follow `[<ticket>] <short description>`.
- Never commit without an approved commit message.
- Never push.

## Do not touch
