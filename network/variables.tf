variable "owner" {
  description = "Owner of the resource"
}

variable "platform" {
  description = "Short name of the department/project/team"
  type        = string
}

variable "region" {
  description = "Default AWS region"
  type        = string
}

variable "vpc" {
  description = "List of the vpc stacks"
  type        = map(any)
}

variable "availability_zones" {
  description = "List of Availability Zones"
  type        = list(string)
}

variable "sso_role_name" {
  description = "Name of the SSO role used for access provisioning"
  type        = string
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes `<major>.<minor>` version to use for the EKS cluster"
  type        = string

  validation {
    condition     = can(regex("^1\\.(2[0-9]|3[0-9])$", var.cluster_version))
    error_message = "Version should be in `<major>.<minor>` format"
  }
}

variable "private_subnet_tags" {
  description = "Map of tags assigned to private VPC subnets"
  type        = map(string)
  default     = {}

  validation {
    condition     = alltrue([for k in keys(var.private_subnet_tags) : can(regex("^[a-z0-9-]+$", k))])
    error_message = "All keys in 'private_subnet_tags' must be lowercase letters, numbers, and hyphens."
  }
}

variable "public_subnet_tags" {
  description = "Map of tags assigned to public VPC subnets"
  type        = map(string)
  default     = {}

  validation {
    condition     = alltrue([for k in keys(var.public_subnet_tags) : can(regex("^[a-z0-9-]+$", k))])
    error_message = "All keys in 'public_subnet_tags' must be lowercase letters, numbers, and hyphens."
  }
}

variable "cluster_addons" {
  description = "Map of cluster addon configurations to enable for the cluster. Addon name can be the map keys or set with `name`"
  type        = any
  default     = {}
}

variable "enable_cluster_creator_admin_permissions" {
  description = "Indicates whether or not to add the cluster creator (the identity used by Terraform) as an administrator via access entry"
  type        = bool
  default     = false
}

variable "enable_cluster_sso_admin_access" {
  description = "If true - provides admin access to the role specified in `sso_role_name` variable"
  type        = bool
  default     = false
}

variable "cluster_access_entries" {
  description = "Map of cluster access entries"
  type        = any
  default     = {}
}

variable "cluster_endpoint_public_access" {
  description = "Indicates whether or not the Amazon EKS public API server endpoint is enabled"
  type        = bool
  default     = true
}

variable "eks_managed_node_groups" {
  description = "EKS node groups map"
  type        = any
  default     = {}
}

variable "eks_node_security_group_additional_rules" {
  description = "List of additional security group rules to add to the node security group created. Set `source_cluster_security_group = true` inside rules to set the `cluster_security_group` as source"
  type        = any
  default     = {}
}