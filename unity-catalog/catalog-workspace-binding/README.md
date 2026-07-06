# catalog-workspace-binding

Binds a Databricks Unity Catalog catalog to a specific workspace, controlling whether the workspace can read or read-write the catalog.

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
| [databricks_catalog_workspace_binding.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/catalog_workspace_binding) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| catalog\_name | (Required) Name of the catalog to bind to the workspace. | `string` | n/a | yes |
| workspace\_id | (Required) ID of the workspace to bind the catalog to. | `string` | n/a | yes |
| binding\_type | (Optional) Binding type. Valid values: BINDING_TYPE_READ_WRITE, BINDING_TYPE_READ_ONLY. | `string` | `"BINDING_TYPE_READ_WRITE"` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the catalog workspace binding. |

## Usage

### Terragrunt

```hcl
# dev/catalog/financeiro/workspace-binding/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

locals {
  env = read_terragrunt_config(find_in_parent_folders("environment.hcl"))
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//catalog-workspace-binding?ref=<commit-sha>"
}

inputs = {
  catalog_name = "dev_financeiro"
  workspace_id = local.env.locals.workspace_id
  binding_type = "BINDING_TYPE_READ_WRITE"
}
```
