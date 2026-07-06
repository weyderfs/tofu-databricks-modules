# mws-credentials

Provisions a Databricks MWS credentials configuration by associating an AWS IAM role ARN with the Databricks account. This resource is a prerequisite for MWS log delivery.

This module operates at the **Databricks Account** level.

## Requirements

| Name | Version |
|------|---------|
| opentofu | >= 1.6.0 |
| databricks | >= 1.119.0, < 2.0.0 |

## Providers

| Name | Version |
|------|---------|
| databricks | >= 1.119.0, < 2.0.0 |

## Resources

| Name | Type |
|------|------|
| [databricks_mws_credentials.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/mws_credentials) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| credentials\_name | (Required) Name of the MWS credentials configuration. | `string` | n/a | yes |
| role\_arn | (Required) ARN of the IAM role granted to Databricks for log delivery. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| credentials\_id | ID of the MWS credentials configuration. Use as input for mws-log-delivery. |
| credentials\_name | Name of the MWS credentials configuration. |

## Usage

### Terragrunt

```hcl
# global/account/mws-credentials/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//mws-credentials?ref=<commit-sha>"
}

inputs = {
  credentials_name = "my-platform-log-delivery-credential"
  role_arn         = "arn:aws:iam::123456789012:role/my-platform-dbx-log-delivery"
}
```
