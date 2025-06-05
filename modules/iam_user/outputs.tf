output "name" {
  description = "The user's name"
  value       = aws_iam_user.this.name
}

output "arn" {
  description = "The user's ARN"
  value       = aws_iam_user.this.arn
}

output "encrypted_password" {
  description = "The encrypted password"
  value       = try(aws_iam_user_login_profile.this[0].encrypted_password, "")
}

output "non_encrypted_password" {
  description = "The encrypted password"
  value       = join("", aws_iam_user_login_profile.this[*].password)
  sensitive   = true
}

output "access_key_id" {
  description = "The access key ID"
  value       = join("", aws_iam_access_key.this[*].id)
}

output "access_key_secret_encrypted" {
  description = "The encrypted access key secret"
  value       = try(aws_iam_access_key.this[0].encrypted_secret, "")
}

output "access_key_secret_non_encrypted" {
  description = "The non encrypted access key secret"
  value       = join("", aws_iam_access_key.this[*].secret)
  sensitive   = true
}