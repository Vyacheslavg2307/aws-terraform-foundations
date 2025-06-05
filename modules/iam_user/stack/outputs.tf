output "iam_user" {
  description = "Map of outputs of a module."
  value = { for k, v in module.this : k => {
    name              = v.name
    arn               = v.arn
    password          = v.non_encrypted_password
    access_key        = v.access_key_id
    access_secret_key = v.access_key_secret_non_encrypted
  } }
  sensitive = true
}
