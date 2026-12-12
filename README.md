# mas-continuous-delivery

CI/CD and Kubernetes configuration for deploying the whole MAS application to a single Azure AKS cluster.

## Environments

| Environment | Purpose | Lifetime | Deployment |
|---|---|---|---|
| DEV | manual testing | until promoted to STAGE | from scratch |
| STAGE | `mas-autotests` | until autotests finish | from scratch |
| PROD | production | permanent | rolling update |

DEV and STAGE never exist at the same time: the cluster runs PROD and at most one of them.

## Flow

```
push to an application repository
   → build.yml: build, unit tests, image to GHCR
   → dev.yml:   DEV from scratch                       ... manual testing ...
   ▶ stage.yml: delete DEV → STAGE from scratch with WireMock → mas-autotests
                  ├─ passed → delete STAGE → prod.yml: approval → rolling update of PROD
                  └─ failed → STAGE stays for analysis
```

## Project structure

```
cluster/                                  # installed once per cluster
charts/
├── mas-service/                          # Helm chart of every Spring Boot application
└── mas-autotests/                        # Helm chart of the mas-autotests Job
environments/<env>/                       # one file per component of an environment
.github/workflows/                        # GitHub Actions
```

## Tech stack

- Azure AKS (Free tier), one cluster
- Helm
- Envoy Gateway (Gateway API), cert-manager with Let's Encrypt
- External Secrets Operator with Azure Key Vault
- RabbitMQ Cluster Operator
- GitHub Actions, GitHub Container Registry
