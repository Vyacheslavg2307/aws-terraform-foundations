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

variable "s3_list" {
  description = "List of S3 buckets"
  type        = map(any)
}
