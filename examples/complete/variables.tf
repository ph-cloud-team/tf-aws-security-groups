variable "vpc_id" {
  description = "VPC ID for the example security group."
  type        = string
  default     = "vpc-0123456789abcdef0"
}

variable "vpc_cidr_block" {
  description = "VPC CIDR block allowed to reach HTTPS in the complete example."
  type        = string
  default     = "10.40.0.0/20"
}
