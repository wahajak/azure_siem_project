# Operations runbook

## Deployment verification

```bash
kubectl -n platform-demo get deploy,pods,svc
kubectl -n platform-demo rollout status deploy/platform-demo
kubectl -n platform-demo logs deploy/platform-demo --tail=100
```

## Common failures

- **ImagePullBackOff:** verify image URI/tag, ECR permissions, and node network access.
- **CrashLoopBackOff:** inspect pod logs and events; verify command, environment, and resource limits.
- **Pending pods:** inspect node capacity, scheduling constraints, and PVC events.
- **Readiness failures:** verify the container listens on port 8000 and `/ready` returns HTTP 200.
- **No metrics:** port-forward the service and request `/metrics`; verify Prometheus scrape configuration.

## Incident response

1. Identify affected namespace, workload, and start time.
2. Capture pod events and logs before restarting.
3. Roll back a bad Helm release with `helm rollback`.
4. Rotate credentials if exposure is suspected.
5. Record root cause, impact, remediation, and follow-up actions.
