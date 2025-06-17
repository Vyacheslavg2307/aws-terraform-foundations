output "iam_users" {
  description = "The Name and ARN of iam users"
  value = {
    for k, v in module.iam_user :
    k => { "name" = v.name, "arn" = v.arn }
  }
}
