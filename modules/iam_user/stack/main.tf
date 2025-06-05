module "this" {
  source = "../"

  for_each = var.iam_users

  environment                    = try(each.value.environment, var.default_iam_users.environment, "dev")
  platform                       = try(each.value.platform, var.default_iam_users.platform, "core")
  service                        = try(each.value.service, var.default_iam_users.service, "service")
  owner                          = try(each.value.owner, var.default_iam_users.owner, "avengers")
  role                           = try(each.value.role, var.default_iam_users.role, "security")
  managed_by                     = try(each.value.managed_by, var.default_iam_users.managed_by, "terraform")
  iam_user_name                  = try(each.value.iam_user_name, var.default_iam_users.iam_user_name)
  path                           = try(each.value.path, var.default_iam_users.path, "/")
  force_destroy                  = try(each.value.force_destroy, var.default_iam_users.force_destroy, false)
  permissions_boundary           = try(each.value.permissions_boundary, var.default_iam_users.permissions_boundary, "")
  pgp_key                        = try(each.value.pgp_key, var.default_iam_users.pgp_key, "")
  password_length                = try(each.value.password_length, var.default_iam_users.password_length, 20)
  password_reset_required        = try(each.value.password_reset_required, var.default_iam_users.password_reset_required, true)
  iam_user_login_profile_enabled = try(each.value.iam_user_login_profile_enabled, var.default_iam_users.iam_user_login_profile_enabled)
  iam_access_key_enabled         = try(each.value.iam_access_key_enabled, var.default_iam_users.iam_access_key_enabled)
  iam_access_key_status          = try(each.value.iam_access_key_status, var.default_iam_users.iam_access_key_status, "Active")
  iam_groups                     = try(each.value.iam_groups, var.default_iam_users.iam_groups, [])
  managed_policies               = try(each.value.managed_policies, var.default_iam_users.managed_policies, [])
  inline_policies                = try(each.value.inline_policies, var.default_iam_users.inline_policies, [])
  existing_policy_arns           = try(each.value.existing_policy_arns, var.default_iam_users.existing_policy_arns, [])
}