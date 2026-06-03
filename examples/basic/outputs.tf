output "security_group_id" {
  description = "ID of the security group."
  value       = module.tf_aws_security_groups.security_group_id
}
