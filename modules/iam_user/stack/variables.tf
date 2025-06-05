variable "default_iam_users" {
  description = "The map of the default values"
  type        = any
  default     = {}
}

variable "iam_users" {
  description = "The map of the iam users"
  type        = any
  default     = {}
}
