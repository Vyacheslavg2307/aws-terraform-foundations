locals {
  # List of default tags for all resources
  common_tags = {
    platform    = var.platform
    environment = var.environment
    owner       = var.owner
    managed_by  = "terraform"
  }
}

module "iam_policy" {
  source = "terraform-aws-modules/iam/aws//modules/iam-policy"

  for_each    = { for p in var.policy_list : p.name => p }
  name        = each.value.name
  description = each.value.description
  policy      = each.value.policy
  tags        = each.value.tags
}