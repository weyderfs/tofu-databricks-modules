# mws-storage-configuration

Provisions a Databricks MWS storage configuration by registering an S3 bucket with the Databricks account. This resource is a prerequisite for MWS log delivery.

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
| [databricks_mws_storage_configurations.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/mws_storage_configurations) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| storage\_configuration\_name | (Required) Name of the MWS storage configuration. | `string` | n/a | yes |
| bucket\_name | (Required) Name of the S3 bucket for log delivery. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| storage\_configuration\_id | ID of the MWS storage configuration. Use as input for mws-log-delivery. |
| storage\_configuration\_name | Name of the MWS storage configuration. |

## Usage

### Terragrunt

```hcl
# global/account/mws-storage-configuration/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//mws-storage-configuration?ref=<commit-sha>"
}

inputs = {
  storage_configuration_name = "my-platform-log-delivery-storage"
  bucket_name                = "my-platform-audit-logs"
}
```
