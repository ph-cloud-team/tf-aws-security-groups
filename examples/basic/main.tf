module "tf_aws_security_groups" {
  source = "../../"

  name        = "dev-eks-nodes-sg"
  description = "Security group for development EKS nodes"
  vpc_id      = var.vpc_id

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
    Name               = "dev-eks-nodes-sg"
    Environment        = "dev"
    Owner              = "platform-team"
    CostCenter         = "shared-services"
    Application        = "eks-platform"
    DataClassification = "internal"
  }
}
