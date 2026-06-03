output "security_group_id" {
  description = "ID of the security group."
  value       = module.tf_aws_security_groups.security_group_id
}

output "ingress_rule_ids" {
  description = "Ingress rule IDs."
  value       = module.tf_aws_security_groups.ingress_rule_ids
}

output "egress_rule_ids" {
  description = "Egress rule IDs."
  value       = module.tf_aws_security_groups.egress_rule_ids
}
