output "iam_policy_arn" {
  value = { for k, v in module.iam_policy : k => v.arn }
}
