module "tf_aws_security_groups" {
  source = "../../"

  name        = "dev-eks-control-plane-sg"
  description = "Security group for development EKS control plane access"
  vpc_id      = var.vpc_id

  ingress_rules = {
    vpc_https = {
      description = "Allow HTTPS from VPC CIDR"
      ip_protocol = "tcp"
      from_port   = 443
      to_port     = 443
      cidr_ipv4   = var.vpc_cidr_block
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
