# Architecture

## Resource Model

The module creates one security group and manages rules with separate resources:

- `aws_security_group.this`
- `aws_vpc_security_group_ingress_rule.*`
- `aws_vpc_security_group_egress_rule.*`

## Boundaries

This module does not create VPCs, endpoints, load balancers, EKS clusters, or network ACLs. Consumers pass `vpc_id` and explicit rule maps.

## Design

Separate rule resources avoid inline-rule drift and make each rule addressable in Terraform state. Rule map keys must remain stable because they become part of Terraform resource addresses.
