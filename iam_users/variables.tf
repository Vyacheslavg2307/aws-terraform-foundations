variable "service" {
  description = "Short name of the service."
  type        = string
}

variable "role" {
  description = "Short name of the service role."
  type        = string
}

variable "environment" {
  description = "Short name of the environment (prod/dev/poc)."
  type        = string
}

variable "platform" {
  description = "Short name of the department/project/team."
  type        = string
}

variable "owner" {
  description = "Owner of the resource."
  type        = string
}

variable "aws_default_region" {
  description = "Default AWS region"
  type        = string
}

variable "iam_users" {
  description = "IAM users list"
  type        = map(any)
}

variable "jenkins_build" {
  description = "Number of Jenkins build which is run this Terraform script. Filled in by Jenkins (env.BUILD_NUMBER)"
  type        = string
  default     = ""
}

variable "jenkins_project" {
  description = "Name of Jenkins project which is run this Terraform script. Filled in by Jenkins (env.JOB_NAME)"
  type        = string
  default     = ""
}

variable "jenkins_user" {
  description = "User in Jenkins who approved the build. Filled in by Jenkins"
  type        = string
  default     = ""
}

variable "ssm_kms_id" {
  type    = string
  default = ""
}

variable "ssm_parameter_enabled" {
  type    = bool
  default = true
}
