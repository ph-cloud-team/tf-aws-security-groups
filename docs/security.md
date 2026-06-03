# Security

## Controls

- No inline security group rules.
- Ingress and egress are explicit.
- SSH ingress is blocked by platform policy.
- Broad ingress is blocked by platform policy.
- Required tags are enforced for ownership and auditability.

## Guidance

Prefer source security group references, VPC CIDRs, or AWS-managed prefix lists over open CIDRs. Keep `0.0.0.0/0` egress limited to controlled protocols and only where workload egress is intentionally required.
