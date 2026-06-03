# tf-aws-security-groups

Enterprise Terraform module for creating AWS security groups with explicit VPC security group rule resources.

## What This Module Creates

- Security group
- IPv4 CIDR ingress rules
- Prefix list ingress rules
- Security-group-reference ingress rules
- IPv4 CIDR egress rules
- Prefix list egress rules
- Security-group-reference egress rules

## Enterprise Defaults

- Inline security group rules are not used.
- Rule keys are stable for predictable plans.
- Each rule must define exactly one target type.
- Rules are revoked on delete by default.
- Required enterprise tags are validated.

## Usage

```hcl
module "eks_control_plane_sg" {
  source  = "gitlab.midhtech.local/cloud_team/tf-modules/aws/network/tf-aws-security-groups/aws"
  version = "1.0.0"

  name        = "dev-eks-control-plane-sg"
  description = "Security group for EKS control plane related access"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    vpc_https = {
      description = "Allow HTTPS from VPC CIDR"
      ip_protocol = "tcp"
      from_port   = 443
      to_port     = 443
      cidr_ipv4   = module.vpc.vpc_cidr_block
    }
  }

  egress_rules = {
    https = {
      description = "Allow HTTPS egress"
      ip_protocol = "tcp"
      from_port   = 443
      to_port     = 443
      cidr_ipv4   = "0.0.0.0/0"
    }
  }

  tags = {
    Name               = "dev-eks-control-plane-sg"
    Environment        = "dev"
    Owner              = "platform-team"
    CostCenter         = "shared-services"
    Application        = "eks-platform"
    DataClassification = "internal"
  }
}
```

## Policy Coverage

This module is designed to satisfy:

- `aws/common/required-tags.rego`
- `aws/common/naming-standards.rego`
- `aws/common/data-classification.rego`
- `aws/ec2/no-ssh-ingress.rego`
- `aws/network/security-group-rules.rego`

## Documentation

- [Architecture](docs/architecture.md)
- [Security](docs/security.md)
- [Usage](docs/usage.md)
