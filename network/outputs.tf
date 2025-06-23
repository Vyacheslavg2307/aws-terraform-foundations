# VPC
output "vpc_id" {
  description = "The ID of the VPC"
  value       = { for name, id in module.vpc : name => id.vpc_id }
}

# CIDR blocks
output "vpc_cidr_block" {
  description = "The CIDR block of the VPC"
  value       = { for name, id in module.vpc : name => id.vpc_cidr_block }
}

# Subnets
output "private_subnets" {
  description = "List of IDs of private subnets"
  value       = { for name, id in module.vpc : name => id.private_subnets }
}

output "public_subnets" {
  description = "List of IDs of public subnets"
  value       = { for name, id in module.vpc : name => id.public_subnets }
}