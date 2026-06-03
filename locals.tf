############################################
# Local values for tf-aws-security-groups
############################################

locals {
  module_name = "tf-aws-security-groups"

  common_tags = merge(
    {
      ManagedBy = "terraform"
      Module    = local.module_name
    },
    var.tags
  )

  ingress_cidr_rules = {
    for name, rule in var.ingress_rules : name => rule
    if try(rule.cidr_ipv4, null) != null
  }

  ingress_prefix_list_rules = {
    for name, rule in var.ingress_rules : name => rule
    if try(rule.prefix_list_id, null) != null
  }

  ingress_security_group_rules = {
    for name, rule in var.ingress_rules : name => rule
    if try(rule.referenced_security_group_id, null) != null
  }

  egress_cidr_rules = {
    for name, rule in var.egress_rules : name => rule
    if try(rule.cidr_ipv4, null) != null
  }

  egress_prefix_list_rules = {
    for name, rule in var.egress_rules : name => rule
    if try(rule.prefix_list_id, null) != null
  }

  egress_security_group_rules = {
    for name, rule in var.egress_rules : name => rule
    if try(rule.referenced_security_group_id, null) != null
  }
}
