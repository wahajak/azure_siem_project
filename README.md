# Azure Sentinel SIEM & Incident Response Lab

A portfolio project demonstrating infrastructure-as-code foundations for Microsoft Sentinel, example KQL detections, incident-response automation design, and a security-aware CI workflow.

> **Project status:** This repository contains implementation examples and templates. No Azure deployment, live Sentinel data ingestion, detection-rule execution, Logic App execution, Slack notification, firewall change, or end-to-end CI security gate is claimed as tested. Complete the validation steps in this README in your own Azure subscription before treating any control as operational.

## Architecture

```mermaid
flowchart LR
  A[Azure identity / platform logs] --> B[Log Analytics Workspace]
  B --> C[Microsoft Sentinel]
  C --> D[Analytics rules - KQL]
  D --> E[Incident automation]
  E --> F[Logic App playbook]
  F --> G[Approved notification / response]
  H[GitHub Actions] --> I[Terraform fmt / validate]
  H --> J[Infrastructure security scan]
```

## Repository layout

| Path | Purpose |
|---|---|
| `azure_siem_pipeline.tf` | Resource group, Log Analytics workspace and Sentinel onboarding |
| `sentinel_detection_rules.kql` | Example detection queries; validate table schemas and tune thresholds |
| `sentinel_playbook.tf` | Logic App/API connection and Sentinel automation-rule example |
| `logic_app_playbook.json` | Illustrative Logic App definition; contains placeholders and is not ready to deploy |
| `sentinel_ci_cd_check.yml` | Original CI alert-check example retained for review; not an active workflow |
| `.github/workflows/terraform-validate.yml` | Static Terraform validation and Checkov scan |
| `sentinel_runbook.md` | Operational guidance and response scenarios |

The unrelated AWS EKS learning project is currently in `aws-eks-platform-engineering/`. It should be moved to its own repository so this repository remains Azure-focused.

## Prerequisites

- Azure subscription with permission to create a resource group, Log Analytics workspace and Microsoft Sentinel onboarding.
- Azure CLI and Terraform CLI.
- A reviewed Terraform plan before any apply.
- For playbooks: a separately configured managed identity/service principal and narrowly scoped permissions for each action.

## Deploy the foundational workspace

1. Authenticate: `az login`.
2. Select the intended subscription: `az account set --subscription "<SUBSCRIPTION_ID>"`.
3. Copy and edit your local variable file: `cp terraform.tfvars.example terraform.tfvars` (do not commit secrets or real subscription IDs).
4. Run:

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

5. Review the plan, estimated costs, region, naming and permissions. Only then run `terraform apply` with explicit approval.

Terraform state can contain sensitive infrastructure metadata. Use a secured remote backend with encryption, access controls, versioning and locking for team use. Do not commit state files or credentials.

## Detection rules

The KQL file is a collection of starting points, not a deployed analytics-rule pack. Before enabling a rule:

1. Confirm the relevant data connector is enabled and data is arriving.
2. Run the query in the target Log Analytics workspace.
3. Confirm table and column names for your connector and schema version.
4. Tune time windows, thresholds, entity mappings, suppression and alert grouping.
5. Test with controlled, authorized events and document expected false positives.

## Incident response safety

The JSON playbook includes placeholder endpoints and illustrative actions. Do not deploy it as-is. Replace placeholders only after designing authentication, input validation, error handling, retry/idempotency, audit logging and least-privilege permissions. Start with notification-only mode. IP blocking, key rotation and account disablement are disruptive actions and must require explicit approval and tested rollback procedures.

## CI validation

The GitHub Actions workflow validates Terraform formatting/syntax and runs Checkov against the Terraform configuration. It does **not** query Sentinel incidents or prove that a deployment is safe. A production release gate must use a dedicated identity, a well-defined severity/time-window policy, fail closed on query/authentication errors, and be tested against controlled test incidents.

## Cost and cleanup

Log ingestion, retention, Sentinel data analysis and automation can incur charges. Check current Azure pricing and workspace commitment/retention settings before deployment. After a lab, inspect resources and remove them only after confirming they are not shared or needed.

## Current validation status

- Repository source reviewed.
- GitHub Actions workflow added for static checks.
- Azure resources: **not deployed by this project update**.
- KQL rules: **not executed against a live workspace**.
- Logic App / response actions: **not integration-tested**.
- Security gate: **not proven to block a release based on live Sentinel incidents**.

See [Microsoft Sentinel documentation](https://learn.microsoft.com/azure/sentinel/overview), [Terraform AzureRM provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs), and [Azure pricing](https://azure.microsoft.com/pricing/).
