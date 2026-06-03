# Usage

## Rule Target Types

Each rule must define exactly one of:

- `cidr_ipv4`
- `prefix_list_id`
- `referenced_security_group_id`

## Example

```hcl
module "security_group" {
  source = "../../"

  name        = "dev-eks-nodes-sg"
  description = "Security group for EKS managed nodes"
  vpc_id      = "vpc-0123456789abcdef0"

  ingress_rules = {
    kubelet_from_control_plane = {
      ip_protocol                  = "tcp"
      from_port                    = 10250
      to_port                      = 10250
      referenced_security_group_id = "sg-0123456789abcdef0"
    }
  }

  tags = {
    Name               = "dev-eks-nodes-sg"
    Environment        = "dev"
    Owner              = "platform-team"
    CostCenter         = "shared-services"
    Application        = "eks-platform"
    DataClassification = "internal"
  }
}
```
