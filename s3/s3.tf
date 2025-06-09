locals {
  # List of default tags for all resources
  common_tags = {
    platform    = var.platform
    environment = var.environment
    owner       = var.owner
    managed_by  = "terraform"
  }
}

module "s3_buckets" {
  for_each = var.s3_list

  source = "git::https://github.com/terraform-aws-modules/terraform-aws-s3-bucket.git?ref=v4.6.0"

  bucket        = each.value["bucket_name"]
  force_destroy = each.value["force_destroy"]

  versioning = {
    enabled = each.value["versioning_enabled"]
  }
  acl    = "private"

  control_object_ownership = true
  object_ownership         = "ObjectWriter"
}
