############################################
# Main resources for tf-aws-security-groups
############################################

resource "aws_security_group" "this" {
  #checkov:skip=CKV2_AWS_5:Reusable security group module only creates the controlled group and rules; attachment is enforced in consuming workload modules and live plans.
  description            = var.description
  name                   = var.name
  revoke_rules_on_delete = var.revoke_rules_on_delete
  vpc_id                 = var.vpc_id

  tags = merge(local.common_tags, {
    Name = var.name
  })
}

resource "aws_vpc_security_group_ingress_rule" "cidr_ipv4" {
  for_each = local.ingress_cidr_rules

  cidr_ipv4         = each.value.cidr_ipv4
  description       = each.value.description
  from_port         = each.value.from_port
  ip_protocol       = each.value.ip_protocol
  security_group_id = aws_security_group.this.id
  to_port           = each.value.to_port
}

resource "aws_vpc_security_group_ingress_rule" "prefix_list" {
  for_each = local.ingress_prefix_list_rules

  description       = each.value.description
  from_port         = each.value.from_port
  ip_protocol       = each.value.ip_protocol
  prefix_list_id    = each.value.prefix_list_id
  security_group_id = aws_security_group.this.id
  to_port           = each.value.to_port
}

resource "aws_vpc_security_group_ingress_rule" "security_group" {
  for_each = local.ingress_security_group_rules

  description                  = each.value.description
  from_port                    = each.value.from_port
  ip_protocol                  = each.value.ip_protocol
  referenced_security_group_id = each.value.referenced_security_group_id
  security_group_id            = aws_security_group.this.id
  to_port                      = each.value.to_port
}

resource "aws_vpc_security_group_egress_rule" "cidr_ipv4" {
  for_each = local.egress_cidr_rules

  cidr_ipv4         = each.value.cidr_ipv4
  description       = each.value.description
  from_port         = each.value.from_port
  ip_protocol       = each.value.ip_protocol
  security_group_id = aws_security_group.this.id
  to_port           = each.value.to_port
}

resource "aws_vpc_security_group_egress_rule" "prefix_list" {
  for_each = local.egress_prefix_list_rules

  description       = each.value.description
  from_port         = each.value.from_port
  ip_protocol       = each.value.ip_protocol
  prefix_list_id    = each.value.prefix_list_id
  security_group_id = aws_security_group.this.id
  to_port           = each.value.to_port
}

resource "aws_vpc_security_group_egress_rule" "security_group" {
  for_each = local.egress_security_group_rules

  description                  = each.value.description
  from_port                    = each.value.from_port
  ip_protocol                  = each.value.ip_protocol
  referenced_security_group_id = each.value.referenced_security_group_id
  security_group_id            = aws_security_group.this.id
  to_port                      = each.value.to_port
}
