# Deployment guide

## 1. Local application

Run the commands in the root README. Verify `/health`, `/ready`, and `/metrics`.

## 2. AWS prerequisites

- An AWS account with permission to create VPC, EC2, EKS, IAM, and ECR resources.
- AWS CLI configured with a dedicated deployment role.
- Terraform 1.6+ and kubectl.
- A reviewed cost estimate and a deletion plan.

Prefer GitHub Actions OIDC with a narrowly scoped IAM role. Do not store AWS access keys in repository secrets.

## 3. Terraform

Copy `terraform.tfvars.example` to a local `terraform.tfvars`, set a unique cluster name and region, then:

```bash
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan
terraform show tfplan
# Apply only after reviewing the plan and expected cost:
terraform apply tfplan
```

The EKS module uses managed node groups. Confirm instance type, desired capacity, Kubernetes version availability, quotas, and regional pricing before applying.

## 4. Configure kubectl

```bash
aws eks update-kubeconfig --region <region> --name <cluster-name>
kubectl get nodes
```

## 5. Deploy the application

```bash
helm upgrade --install platform-demo ./deploy/helm/platform-demo \
  --namespace platform-demo --create-namespace
kubectl -n platform-demo rollout status deployment/platform-demo
kubectl -n platform-demo get pods,svc
```

## 6. Cleanup

Delete Helm release first, then destroy infrastructure from the same Terraform working directory:

```bash
helm uninstall platform-demo -n platform-demo
terraform destroy
```

Review retained ECR images, load balancers, NAT gateways, snapshots, and log groups separately. Terraform destroy may not remove resources created outside Terraform.
