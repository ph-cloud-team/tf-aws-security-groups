############################################
# Outputs for tf-aws-security-groups
############################################

output "module_name" {
  description = "Name of the Terraform module."
  value       = local.module_name
}

output "security_group_id" {
  description = "ID of the security group."
  value       = aws_security_group.this.id
}

output "security_group_arn" {
  description = "ARN of the security group."
  value       = aws_security_group.this.arn
}

output "security_group_name" {
  description = "Name of the security group."
  value       = aws_security_group.this.name
}

output "ingress_rule_ids" {
  description = "Ingress rule IDs keyed by rule type and rule name."
  value = merge(
    { for name, rule in aws_vpc_security_group_ingress_rule.cidr_ipv4 : "cidr:${name}" => rule.id },
    { for name, rule in aws_vpc_security_group_ingress_rule.prefix_list : "prefix-list:${name}" => rule.id },
    { for name, rule in aws_vpc_security_group_ingress_rule.security_group : "security-group:${name}" => rule.id }
  )
}

output "egress_rule_ids" {
  description = "Egress rule IDs keyed by rule type and rule name."
  value = merge(
    { for name, rule in aws_vpc_security_group_egress_rule.cidr_ipv4 : "cidr:${name}" => rule.id },
    { for name, rule in aws_vpc_security_group_egress_rule.prefix_list : "prefix-list:${name}" => rule.id },
    { for name, rule in aws_vpc_security_group_egress_rule.security_group : "security-group:${name}" => rule.id }
  )
}
