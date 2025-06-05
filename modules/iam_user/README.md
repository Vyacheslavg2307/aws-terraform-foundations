# AWS IAM User Terraform module

## Notes


## Usage

```hcl
module "iam_user" {
  source = "../modules/iam_users"

  environment = "dev"
  platform    = "lcp"
  service     = "portal"

  iam_user_name                  = "terraform_test_iam_user"
  iam_user_login_profile_enabled = true
  iam_access_key_enabled         = true
  ssm_kms_id                     = "arn:aws:kms:us-east-1:12345678910:alias/XXXXXX-XXXX-XXXXX"
  ssm_parameter_enabled          = true
  inline_policies = [
    {
      name = "test-policy-terragrunt"
      policy = [
        {
          sid = "test1"
          effect = "Allow"
          actions = [
            "s3:ListAllMyBuckets",
            "s3:GetBucketLocation",
            "s3:ListBucket"
          ]
          resources = ["*"]
        },
        {
          sid = "test2"
          effect = "Allow"
          actions = [
            "s3:ListBucket",
            "s3:Get*",
            "s3:Put*",
            "s3:DeleteObject*"
          ]
          resources = [
            "arn:aws:s3:::test-packages-*",
            "arn:aws:s3:::test-packages-*/*"
          ]
          condition = [
            {
              test = "ForAnyValue:StringEquals"
              variable = "ec2:Vpc"
              values = ["arn:aws:ec2:us-east-1:123456789012:vpc/vpc-0394h553j13233fed", "arn:aws:ec2:us-east-1:123456789012:vpc/vpc-0394h553j13233fed"]
            }
          ]
        }
      ]
    }
  ]
  managed_policies = [
    {
      name = "test-policy-terragrunt"
      policy = [
        {
          sid = "test2"
          effect = "Allow"
          actions = [
            "s3:ListBucket"
          ]
          resources = ["*"]
        }
      ]
    }
  ]
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 0.13.0 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [aws_iam_access_key.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_access_key) | resource |
| [aws_iam_policy.managed](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_policy) | resource |
| [aws_iam_user.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user) | resource |
| [aws_iam_user_group_membership.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_group_membership) | resource |
| [aws_iam_user_login_profile.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_login_profile) | resource |
| [aws_iam_user_policy.inline](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy) | resource |
| [aws_iam_user_policy_attachment.existing](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_iam_user_policy_attachment.managed](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_user_policy_attachment) | resource |
| [aws_iam_policy_document.inline](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |
| [aws_iam_policy_document.managed](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/iam_policy_document) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_environment"></a> [environment](#input\_environment) | Short name of the environment (prod/dev/poc) | `string` | `"dev"` | no |
| <a name="input_existing_policy_arns"></a> [existing\_policy\_arns](#input\_existing\_policy\_arns) | (Optional, default []) A list of a valid existing policy arns | `any` | `[]` | no |
| <a name="input_force_destroy"></a> [force\_destroy](#input\_force\_destroy) | (Optional, default false) When destroying this user, destroy even if it has non-Terraform-managed IAM access keys, login profile or MFA devices. | `bool` | `false` | no |
| <a name="input_iam_access_key_enabled"></a> [iam\_access\_key\_enabled](#input\_iam\_access\_key\_enabled) | (Required) Allow to create key pair | `bool` | n/a | yes |
| <a name="input_iam_access_key_status"></a> [iam\_access\_key\_status](#input\_iam\_access\_key\_status) | (Optional, Active) Access key status to apply. Defaults to Active. Valid values are Active and Inactive | `string` | `"Active"` | no |
| <a name="input_iam_groups"></a> [iam\_groups](#input\_iam\_groups) | (Optional, default []) List of groups in which iam user could be added | `list(string)` | `[]` | no |
| <a name="input_iam_user_login_profile_enabled"></a> [iam\_user\_login\_profile\_enabled](#input\_iam\_user\_login\_profile\_enabled) | (Required) Allow to create password for IAM user | `bool` | n/a | yes |
| <a name="input_iam_user_name"></a> [iam\_user\_name](#input\_iam\_user\_name) | (Required) The user's name. The name must consist of upper and lowercase alphanumeric characters with no spaces. You can also include any of the following characters: =,.@-\_. | `string` | n/a | yes |
| <a name="input_inline_policies"></a> [inline\_policies](#input\_inline\_policies) | (Optional, default []) A valid inline policy document. | `any` | `[]` | no |
| <a name="input_managed_by"></a> [managed\_by](#input\_managed\_by) | Owner of the resource | `string` | `"terraform"` | no |
| <a name="input_managed_policies"></a> [managed\_policies](#input\_managed\_policies) | (Optional, default []) A valid managed policy document. | `any` | `[]` | no |
| <a name="input_owner"></a> [owner](#input\_owner) | Owner of the resource | `string` | `"avengers"` | no |
| <a name="input_password_length"></a> [password\_length](#input\_password\_length) | (Optional, default 20) The length of the generated password on resource creation. Only applies on resource creation. | `number` | `20` | no |
| <a name="input_password_reset_required"></a> [password\_reset\_required](#input\_password\_reset\_required) | (Optional, default true) Whether the user should be forced to reset the generated password on resource creation. | `bool` | `true` | no |
| <a name="input_path"></a> [path](#input\_path) | (Optional, default /) Path in which to create the user. | `string` | `"/"` | no |
| <a name="input_permissions_boundary"></a> [permissions\_boundary](#input\_permissions\_boundary) | (Optional) The ARN of the policy that is used to set the permissions boundary for the user | `string` | `""` | no |
| <a name="input_pgp_key"></a> [pgp\_key](#input\_pgp\_key) | (Optional) Either a base-64 encoded PGP public key, or a keybase username in the form keybase:username. Only applies on resource creation. | `string` | `""` | no |
| <a name="input_platform"></a> [platform](#input\_platform) | Short name of the department/project/team | `string` | `"core"` | no |
| <a name="input_role"></a> [role](#input\_role) | Role of the service | `string` | `"security"` | no |
| <a name="input_service"></a> [service](#input\_service) | Service name | `string` | `"service"` | no |
| <a name="input_ssm_kms_id"></a> [ssm\_kms\_id](#input\_ssm\_kms\_id) | KMS Key id to Encrypt SSM Parameter | `string` | `""` | no |
| <a name="input_ssm_parameter_enabled"></a> [ssm\_parameter\_enabled](#input\_ssm\_parameter\_enabled) | To store Master Password in the SSM Parameter | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_access_key_id"></a> [access\_key\_id](#output\_access\_key\_id) | The access key ID |
| <a name="output_access_key_secret_encrypted"></a> [access\_key\_secret\_encrypted](#output\_access\_key\_secret\_encrypted) | The encrypted access key secret |
| <a name="output_access_key_secret_non_encrypted"></a> [access\_key\_secret\_non\_encrypted](#output\_access\_key\_secret\_non\_encrypted) | The non encrypted access key secret |
| <a name="output_arn"></a> [arn](#output\_arn) | The user's ARN |
| <a name="output_encrypted_password"></a> [encrypted\_password](#output\_encrypted\_password) | The encrypted password |
| <a name="output_name"></a> [name](#output\_name) | The user's name |
| <a name="output_non_encrypted_password"></a> [non\_encrypted\_password](#output\_non\_encrypted\_password) | The encrypted password |
