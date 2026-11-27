# Security controls

- Run the application as a non-root user.
- Use read-only root filesystem and drop Linux capabilities in Kubernetes.
- Set CPU and memory requests/limits.
- Use Kubernetes service accounts with least-privilege RBAC.
- Use ECR image scanning and pin production images by digest.
- Use GitHub Actions OIDC for AWS authentication; avoid static access keys.
- Scan Terraform with Checkov and containers with Trivy before release.
- Keep secrets in AWS Secrets Manager or an approved secret manager; never put secret values in Helm values or Git.
- Restrict public API access and configure TLS at the ingress/load-balancer layer before production.
- Define log retention and avoid logging credentials or personal data.

This is a reference implementation, not a compliance certification. Complete threat modelling, penetration testing, and account-specific IAM review before production use.
