variable "environment" {
  description = "Short name of the environment (prod/dev/poc)"
  type        = string
}

variable "owner" {
  description = "Owner of the resource"
}

variable "platform" {
  description = "Short name of the department/project/team"
  type        = string
}

variable "aws_default_region" {
  description = "Default AWS region"
  type        = string
}

variable "policy_list" {
  description = "List of IAM policies"
  type = list(object({
    name        = string
    description = string
    policy      = string
    tags        = map(string)
  }))
  default = []
}

