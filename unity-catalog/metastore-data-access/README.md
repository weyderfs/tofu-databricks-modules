# metastore-data-access

Provisions a Databricks Unity Catalog metastore data access configuration backed by an AWS IAM role. Used to grant the metastore access to its managed S3 storage root.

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
| [databricks_metastore_data_access.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/metastore_data_access) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| metastore\_id | (Required) ID of the metastore to attach the data access configuration to. | `string` | n/a | yes |
| name | (Required) Name of the data access configuration. | `string` | n/a | yes |
| role\_arn | (Required) ARN of the AWS IAM role used as the storage credential. | `string` | n/a | yes |
| is\_default | (Optional) Whether this data access configuration is the metastore default. | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the metastore data access configuration. |
| name | Name of the metastore data access configuration. |

## Usage

### Terragrunt

```hcl
# global/account/metastore-data-access/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}

dependency "metastore" {
  config_path = "../metastore"
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//unity-catalog/metastore-data-access?ref=<commit-sha>"
}

inputs = {
  metastore_id = dependency.metastore.outputs.id
  name         = "my-platform-uc-storage-credential"
  role_arn     = "arn:aws:iam::123456789012:role/my-platform-uc-storage-credential"
  is_default   = true
}
```
