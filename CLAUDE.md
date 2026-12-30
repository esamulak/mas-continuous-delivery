# mas-continuous-delivery

## What it is

Continuous delivery of the whole MAS application to the DEV, STAGE and PROD environments.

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
├── mas-backend-services/                 # Helm chart of mas-backend-services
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

- Keep everything cloud-agnostic plain Kubernetes; put everything Azure-specific in `cluster/azure/`.
- Run external systems (RabbitMQ, simulators) in the cluster, not as cloud services.
- Expose only `mas-frontend` publicly; keep backend services cluster-internal.
- Keep secrets in an external secret store as `<namespace>-<name>` and sync them with External Secrets Operator; never commit secrets.
- Put defaults in charts; put only differences in `environments/<env>/`.
- Keep fixed settings (probes, security context, port) in templates; expose in values.yaml only what environments change.
- Set `enableServiceLinks: false` in every application chart.
- One file per component in `environments/<env>/`, named after the component, the same in every environment.
- Deploy a component to an environment only if it has a file in `environments/<env>/`; leave the file empty when chart defaults suffice.
- Put everything that must survive deleting an environment in `cluster/`.
- Run only one environment at a time.
- Create DEV and STAGE from scratch and delete them when done; start and stop PROD keeping its data.
- Omit fields that equal Kubernetes or Helm defaults.
- Add configuration only when it is needed now.
- Do not write comments in files, except in Project structure.
- Prefer free and open source solutions and the cheapest sufficient cloud resources.
- Prefer the simplest solution that follows established best practices proven in commercial projects.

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
