module "iam_user" {
  for_each = var.iam_users

  source = "../modules/iam_user"

  platform    = var.platform
  environment = var.environment
  owner       = var.owner

  iam_user_name                  = each.value["name"]
  iam_access_key_enabled         = each.value["create_iam_access_key"]
  iam_user_login_profile_enabled = each.value["create_iam_user_login_profile"]
  force_destroy                  = each.value["force_destroy"]
  existing_policy_arns           = each.value["iam_user_existing_policy_arns"]
}
