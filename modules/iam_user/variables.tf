variable "environment" {
  description = "Short name of the environment (prod/dev/poc)"
  type        = string
  default     = "dev"
}

variable "platform" {
  description = "Short name of the department/project/team"
  type        = string
  default     = "core"
}

variable "service" {
  description = "Service name"
  type        = string
  default     = "service"
}

variable "owner" {
  description = "Owner of the resource"
  type        = string
  default     = "avengers"
}

variable "role" {
  description = "Role of the service"
  type        = string
  default     = "security"
}

variable "managed_by" {
  description = "Owner of the resource"
  type        = string
  default     = "terraform"
}

variable "iam_user_name" {
  description = "(Required) The user's name. The name must consist of upper and lowercase alphanumeric characters with no spaces. You can also include any of the following characters: =,.@-_."
  type        = string
}

variable "path" {
  description = "(Optional, default /) Path in which to create the user."
  type        = string
  default     = "/"
}

variable "force_destroy" {
  description = "(Optional, default false) When destroying this user, destroy even if it has non-Terraform-managed IAM access keys, login profile or MFA devices."
  type        = bool
  default     = false
}

variable "permissions_boundary" {
  description = "(Optional) The ARN of the policy that is used to set the permissions boundary for the user"
  type        = string
  default     = ""
}

variable "pgp_key" {
  description = "(Optional) Either a base-64 encoded PGP public key, or a keybase username in the form keybase:username. Only applies on resource creation."
  type        = string
  default     = ""
}

variable "password_length" {
  description = "(Optional, default 20) The length of the generated password on resource creation. Only applies on resource creation."
  type        = number
  default     = 20
}

variable "password_reset_required" {
  description = "(Optional, default true) Whether the user should be forced to reset the generated password on resource creation."
  type        = bool
  default     = true
}

variable "iam_user_login_profile_enabled" {
  description = "(Required) Allow to create password for IAM user"
  type        = bool
}

variable "iam_access_key_enabled" {
  description = "(Required) Allow to create key pair"
  type        = bool
}

variable "iam_access_key_status" {
  description = "(Optional, Active) Access key status to apply. Defaults to Active. Valid values are Active and Inactive"
  type        = string
  default     = "Active"
}

variable "iam_groups" {
  description = "(Optional, default []) List of groups in which iam user could be added"
  type        = list(string)
  default     = []
}

variable "managed_policies" {
  description = "(Optional, default []) A valid managed policy document."
  type        = any
  default     = []
}

variable "inline_policies" {
  description = "(Optional, default []) A valid inline policy document."
  type        = any
  default     = []
}

variable "existing_policy_arns" {
  description = "(Optional, default []) A list of a valid existing policy arns"
  type        = any
  default     = []
}

variable "ssm_parameter_enabled" {
  description = "To store Master Password in the SSM Parameter"
  type        = bool
  default     = false
}

variable "ssm_kms_id" {
  description = "KMS Key id to Encrypt SSM Parameter"
  type        = string
  default     = ""
}
