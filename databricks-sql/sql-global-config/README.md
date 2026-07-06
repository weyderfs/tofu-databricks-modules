# sql-global-config

Configures workspace-level SQL settings, including the default security policy and serverless compute preference. This resource is a singleton — only one instance should exist per workspace.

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
| [databricks_sql_global_config.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/sql_global_config) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| security\_policy | (Optional) Security policy for SQL warehouses. Valid values: DATA_ACCESS_CONTROL, PASSTHROUGH. | `string` | `"DATA_ACCESS_CONTROL"` | no |
| enable\_serverless\_compute | (Optional) Whether to enable serverless compute as the default for SQL warehouses. | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the SQL global config resource. |

## Usage

### Terragrunt

```hcl
# dev/sql-global-config/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//sql-global-config?ref=<commit-sha>"
}

inputs = {
  security_policy           = "DATA_ACCESS_CONTROL"
  enable_serverless_compute = true
}
```
