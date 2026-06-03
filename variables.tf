############################################
# Input variables for tf-aws-security-groups
############################################

variable "name" {
  description = "Name of the security group."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.name))
    error_message = "name must be lowercase DNS-safe text between 3 and 63 characters."
  }
}

variable "description" {
  description = "Description for the security group."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the security group is created."
  type        = string
}

variable "revoke_rules_on_delete" {
  description = "Revoke rules before deleting the security group."
  type        = bool
  default     = true
}

variable "ingress_rules" {
  description = "Ingress rules keyed by stable rule name. Set exactly one target: cidr_ipv4, prefix_list_id, or referenced_security_group_id."
  type = map(object({
    description                  = optional(string, null)
    ip_protocol                  = string
    from_port                    = optional(number, null)
    to_port                      = optional(number, null)
    cidr_ipv4                    = optional(string, null)
    prefix_list_id               = optional(string, null)
    referenced_security_group_id = optional(string, null)
  }))
  default = {}

  validation {
    condition = alltrue([
      for rule in values(var.ingress_rules) :
      length(compact([
        try(rule.cidr_ipv4, null),
        try(rule.prefix_list_id, null),
        try(rule.referenced_security_group_id, null),
      ])) == 1
    ])
    error_message = "Each ingress rule must set exactly one of cidr_ipv4, prefix_list_id, or referenced_security_group_id."
  }
}

variable "egress_rules" {
  description = "Egress rules keyed by stable rule name. Set exactly one target: cidr_ipv4, prefix_list_id, or referenced_security_group_id."
  type = map(object({
    description                  = optional(string, null)
    ip_protocol                  = string
    from_port                    = optional(number, null)
    to_port                      = optional(number, null)
    cidr_ipv4                    = optional(string, null)
    prefix_list_id               = optional(string, null)
    referenced_security_group_id = optional(string, null)
  }))
  default = {}

  validation {
    condition = alltrue([
      for rule in values(var.egress_rules) :
      length(compact([
        try(rule.cidr_ipv4, null),
        try(rule.prefix_list_id, null),
        try(rule.referenced_security_group_id, null),
      ])) == 1
    ])
    error_message = "Each egress rule must set exactly one of cidr_ipv4, prefix_list_id, or referenced_security_group_id."
  }
}

variable "tags" {
  description = "Required enterprise tags applied to supported resources."
  type        = map(string)

  validation {
    condition = alltrue([
      for key in ["Name", "Environment", "Owner", "CostCenter", "Application", "DataClassification"] :
      contains(keys(var.tags), key) && trimspace(var.tags[key]) != ""
    ])
    error_message = "tags must include non-empty Name, Environment, Owner, CostCenter, Application, and DataClassification values."
  }
}
