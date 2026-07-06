# catalog

Provisions a single Databricks Unity Catalog catalog.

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
| [databricks_catalog.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/catalog) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Name of the catalog. | `string` | n/a | yes |
| storage\_root | (Optional) S3 URL used as the managed storage root for the catalog. | `string` | `null` | no |
| comment | (Optional) Free-form text describing the catalog. | `string` | `null` | no |
| properties | (Optional) Extensible key-value metadata for the catalog. | `map(string)` | `{}` | no |
| owner | (Optional) Username, group name, or service principal application_id that owns the catalog. Defaults to the identity that created the resource. | `string` | `null` | no |
| force\_destroy | (Optional) When true, allows deleting the catalog even if it contains non-empty schemas (drops them cascadingly). | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the catalog. |
| name | Name of the catalog. |

## Usage

### Terragrunt

```hcl
# dev/catalog/financeiro/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//catalog?ref=<commit-sha>"
}

inputs = {
  name         = "dev_financeiro"
  storage_root = "s3://my-platform-datalake-dev/catalogs/dev_financeiro"

  properties = {
    domain     = "financeiro"
    managed_by = "terragrunt"
  }
}
```
