# metastore

Provisions a Databricks Unity Catalog Metastore.

This module operates at the **Databricks Account** level and should be executed once per region. The same metastore is shared across all workspaces in the account/region.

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
| [databricks_metastore.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/metastore) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Name of the Unity Catalog metastore. | `string` | n/a | yes |
| aws\_region | (Optional) AWS region where the metastore is deployed. | `string` | `"us-east-1"` | no |
| storage\_root | (Optional) S3 URI used as the metastore storage root (e.g. `s3://bucket/prefix`). | `string` | `null` | no |
| force\_destroy | (Optional) Whether to allow deletion of the metastore even when it is not empty. | `bool` | `false` | no |
| owner | (Optional) Principal (user email or group display name) that owns the metastore. Owners have full admin permissions over the metastore and all its catalogs. When `null`, ownership is left unchanged. | `string` | `null` | no |
| delta\_sharing\_scope | (Optional) Delta Sharing scope. Valid values: `INTERNAL`, `INTERNAL_AND_EXTERNAL`. | `string` | `"INTERNAL"` | no |
| delta\_sharing\_recipient\_token\_lifetime\_in\_seconds | (Optional) Expiration duration for Delta Sharing recipient tokens in seconds. `0` means no expiration. | `number` | `0` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | Unity Catalog Metastore ID. Use this value in workspace-level configurations. |
| name | Name of the metastore. |

## Usage

### Terragrunt

```hcl
# global/account/deployment/metastore/terragrunt.hcl

include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}

terraform {
  source = "git::https://github.com/weyderfs/tofu-databricks-modules.git//unity-catalog/metastore"
}

dependency "metastore_admins" {
  config_path = "../../identity/groups/metastore-admins"
}

inputs = {
  name                = "metastore_aws_east_us_1"
  aws_region          = "us-east-1"
  delta_sharing_scope = "INTERNAL"
  owner               = dependency.metastore_admins.outputs.display_name
}
```
