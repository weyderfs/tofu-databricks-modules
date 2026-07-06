# metastore-assignment

Assigns a Databricks Unity Catalog metastore to a single workspace. Instantiate this module once per workspace.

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
| [databricks_metastore_assignment.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/metastore_assignment) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| metastore\_id | (Required) ID of the metastore to assign to the workspace. | `string` | n/a | yes |
| workspace\_id | (Required) ID of the workspace to assign the metastore to. | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the metastore assignment. |

## Usage

### Terragrunt

Instantiate this module once per workspace. Use a `dependency` block to reference the metastore output.

```hcl
# global/account/metastore-assignment/dev/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}

dependency "metastore" {
  config_path = "../../metastore"
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//unity-catalog/metastore-assignment?ref=<commit-sha>"
}

inputs = {
  metastore_id = dependency.metastore.outputs.id
  workspace_id = "1234567890123456"
}
```
