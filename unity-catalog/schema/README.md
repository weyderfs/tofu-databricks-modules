# schema

Provisions a single Databricks Unity Catalog schema inside an existing catalog.

This module operates at the **Databricks Workspace** level.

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
| [databricks_schema.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/schema) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| catalog\_name | (Required) Name of the parent catalog. | `string` | n/a | yes |
| name | (Required) Name of the schema. | `string` | n/a | yes |
| storage\_root | (Optional) S3 URL used as the managed storage root for the schema. | `string` | `null` | no |
| comment | (Optional) Free-form text describing the schema. | `string` | `null` | no |
| properties | (Optional) Extensible key-value metadata for the schema. | `map(string)` | `{}` | no |
| owner | (Optional) Username, group name, or service principal application_id that owns the schema. Defaults to the identity that created the resource. | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the schema. |
| name | Name of the schema. |

## Usage

### Terragrunt

```hcl
# dev/catalog/financeiro/schema/bronze/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//schema?ref=<commit-sha>"
}

inputs = {
  catalog_name = "dev_financeiro"
  name         = "bronze"
  storage_root = "s3://my-platform-datalake-dev/catalogs/dev_financeiro/bronze"
}
```
