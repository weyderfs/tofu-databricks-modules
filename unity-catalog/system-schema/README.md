# system-schema

Enables or disables a Databricks Unity Catalog system schema (e.g. billing, lineage, access). Instantiate this module once per system schema to enable.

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
| [databricks_system_schema.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/system_schema) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| schema | (Required) Name of the system schema to enable. Valid values: access, billing, compute, lineage, marketplace, operational\_data. | `string` | n/a | yes |
| state | (Optional) State of the system schema. Valid values: enable, disable. | `string` | `"enable"` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the system schema resource. |

## Usage

### Terragrunt

```hcl
# dev/system-schema/billing/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//system-schema?ref=<commit-sha>"
}

inputs = {
  schema = "billing"
}
```
