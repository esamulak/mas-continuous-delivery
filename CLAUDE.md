# mas-continuous-delivery

## What it is

Continuous delivery of the MAS application.

## Tech stack

- Azure AKS
- Azure Key Vault
- Helm
- Envoy Gateway
- GitHub Actions

## Project structure

```
cluster/                                  # installed once per cluster
└── azure/                                # Azure-specific configuration
charts/
├── mas-backend-services/                 # Helm chart of MAS backend services
├── mas-frontend/                         # Helm chart of mas-frontend
├── mas-autotests/                        # Helm chart of mas-autotests
├── mas-external-systems/                 # Helm chart of mas-external-systems
└── rabbitmq/                             # Helm chart of RabbitMQ
environments/
├── dev/                                  # manual testing
├── stage/                                # automated tests
└── prod/                                 # production
.github/workflows/                        # CI/CD pipelines
```

## Code style

- Expose in `values.yaml` only what environments change.
- Run only one environment at a time; create DEV and STAGE from scratch, keep PROD data.
- Omit default values and configuration not needed now.
- Do not write comments in files, except in Project structure.
- Prefer the simplest and cheapest solution proven in commercial projects.

## Workflow

Stop at every step for approval.

1. Propose the solution of the next step.
2. After approval, implement it.
3. Propose a commit message; after approval, commit.
4. Add a repeating pattern to this file only if the code does not already show it.

## Git

- Commit messages follow `[<ticket>] <short description>`.
- Never commit without an approved commit message.
- Never push.

## Do not touch
