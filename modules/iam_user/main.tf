locals {
  common_tags = {
    platform    = var.platform
    service     = var.service
    environment = var.environment
    owner       = var.owner
    role        = var.role
    managed_by  = var.managed_by
  }
}

resource "aws_iam_user" "this" {
  name = var.iam_user_name

  path                 = var.path
  force_destroy        = var.force_destroy
  permissions_boundary = var.permissions_boundary

  tags = local.common_tags
}

resource "aws_iam_user_login_profile" "this" {
  count = var.iam_user_login_profile_enabled ? 1 : 0

  user = aws_iam_user.this.name

  pgp_key                 = var.pgp_key
  password_length         = var.password_length
  password_reset_required = var.password_reset_required
}

resource "aws_iam_access_key" "this" {
  count = var.iam_access_key_enabled ? 1 : 0

  user    = aws_iam_user.this.name
  pgp_key = var.pgp_key
  status  = var.iam_access_key_status
}

resource "aws_iam_user_group_membership" "this" {
  count = length(var.iam_groups) > 0 ? 1 : 0

  user   = aws_iam_user.this.name
  groups = var.iam_groups
}

resource "aws_iam_policy" "managed" {
  for_each = { for k, v in var.managed_policies : k => v }

  name        = each.value.name
  description = try(each.value.description, "")

  policy = data.aws_iam_policy_document.managed[each.key].json

  tags = local.common_tags
}

data "aws_iam_policy_document" "managed" {
  for_each = { for k, v in var.managed_policies : k => v.policy }

  dynamic "statement" {
    for_each = each.value
    content {
      sid       = try(statement.value.sid, "")
      effect    = try(statement.value.effect, "Allow")
      actions   = statement.value.actions
      resources = statement.value.resources

      dynamic "condition" {
        for_each = length(try(statement.value.condition, [])) == 0 ? [] : try(statement.value.condition, [])
        content {
          test     = condition.value.test
          variable = condition.value.variable
          values   = condition.value.values
        }
      }
    }
  }
}

resource "aws_iam_user_policy_attachment" "managed" {
  for_each = { for k, v in var.managed_policies : k => v }

  user       = aws_iam_user.this.name
  policy_arn = aws_iam_policy.managed[each.key].arn
}

resource "aws_iam_user_policy" "inline" {
  for_each = { for k, v in var.inline_policies : k => v }

  name   = each.value.name
  policy = data.aws_iam_policy_document.inline[each.key].json
  user   = aws_iam_user.this.name
}

data "aws_iam_policy_document" "inline" {
  for_each = { for k, v in var.inline_policies : k => v.policy }

  dynamic "statement" {
    for_each = each.value
    content {
      sid       = try(statement.value.sid, "")
      effect    = try(statement.value.effect, "Allow")
      actions   = statement.value.actions
      resources = statement.value.resources

      dynamic "condition" {
        for_each = length(try(statement.value.condition, [])) == 0 ? [] : try(statement.value.condition, [])
        content {
          test     = condition.value.test
          variable = condition.value.variable
          values   = condition.value.values
        }
      }
    }
  }
}

resource "aws_iam_user_policy_attachment" "existing" {
  count = length(var.existing_policy_arns)

  user       = aws_iam_user.this.name
  policy_arn = var.existing_policy_arns[count.index]
}

resource "aws_ssm_parameter" "secret_ssm" {
  count = var.ssm_parameter_enabled ? 1 : 0

  name        = aws_iam_user.this.name
  description = "Credentials for the IAM user ${aws_iam_user.this.name}"
  type        = "SecureString"

  key_id = var.ssm_kms_id

  value = jsonencode({
    "ARN"        = "${aws_iam_user.this.arn}"
    "Key_Id"     = "${aws_iam_access_key.this[*].id}"
    "Key_Secret" = "${aws_iam_access_key.this[*].secret}"
  })

  tags = merge({
    Name = "${aws_iam_user.this.name}"
    role = "parameter"
  }, local.common_tags)
}