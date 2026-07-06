# volume

Provisions a single Databricks Unity Catalog volume inside an existing schema.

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
| [databricks_volume.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/volume) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Name of the volume. | `string` | n/a | yes |
| catalog\_name | (Required) Name of the parent catalog. | `string` | n/a | yes |
| schema\_name | (Required) Name of the parent schema. | `string` | n/a | yes |
| volume\_type | (Required) Volume type. Valid values: MANAGED, EXTERNAL. | `string` | n/a | yes |
| storage\_location | (Optional) S3 URL for the volume storage location. Required for EXTERNAL volumes. | `string` | `null` | no |
| comment | (Optional) Free-form text describing the volume. | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the volume. |
| name | Name of the volume. |

## Usage

### Terragrunt

```hcl
# dev/catalog/financeiro/schema/bronze/volume/landing/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//volume?ref=<commit-sha>"
}

inputs = {
  name         = "landing"
  catalog_name = "dev_financeiro"
  schema_name  = "bronze"
  volume_type  = "MANAGED"
}
```
