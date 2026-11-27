# AWS EKS Platform Engineering

A production-oriented, reproducible platform engineering reference project. It provisions an AWS network and EKS cluster with Terraform, packages a sample FastAPI service, deploys it with Helm, and demonstrates GitOps, CI security gates, and observability.

> **Cost and safety:** AWS resources are optional and can incur charges. The default workflow runs local validation only. Do not apply Terraform until you have reviewed the plan, region, quotas, and estimated cost.

## Architecture

```mermaid
flowchart TB
  Dev[Developer] --> GH[GitHub Actions]
  GH --> Scan[Tests and Security Scans]
  GH --> ECR[Amazon ECR]
  GH --> Argo[Argo CD]
  Argo --> EKS[Amazon EKS]
  EKS --> App[FastAPI Workload]
  App --> Prom[Prometheus]
  Prom --> Graf[Grafana]
  TF[Terraform] --> VPC[VPC and Subnets]
  TF --> EKS
  TF --> ECR
```

## Repository layout

- `app/`: FastAPI sample service, tests, and container build.
- `infra/terraform/`: reusable network and EKS infrastructure.
- `deploy/helm/`: Kubernetes Helm chart.
- `deploy/argocd/`: Argo CD Application example.
- `.github/workflows/`: pull-request validation and optional image publishing.
- `docs/`: architecture, operations, security, and cost guidance.

## Quick start (local)

Requirements: Python 3.11+, Docker, kubectl, Helm, Terraform 1.6+.

```bash
cd app
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
pytest -q
uvicorn main:app --host 0.0.0.0 --port 8000
```

In another terminal:

```bash
curl http://localhost:8000/health
curl http://localhost:8000/ready
curl http://localhost:8000/metrics
```

Build the container:

```bash
docker build -t eks-platform-demo:local app
docker run --rm -p 8000:8000 eks-platform-demo:local
```

## Validate infrastructure

```bash
cd infra/terraform
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

A live deployment requires AWS credentials, IAM permissions, and explicit approval. See [deployment guide](docs/deployment.md).

## Project status

This repository is an implementation starter with executable local app tests and infrastructure definitions. A successful local test does not imply that AWS infrastructure has been deployed. Live AWS, EKS, Argo CD, and monitoring validation must be performed in an account with appropriate permissions.

## Security

Never commit AWS keys, kubeconfigs, Terraform state, tfvars containing secrets, or real credentials. Use GitHub OIDC for AWS roles rather than long-lived access keys. Review [security](docs/security.md) before deployment.
