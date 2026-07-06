# grants

Manages Databricks Unity Catalog privilege grants on a single securable object (catalog, schema, external location, storage credential, volume, or table). Replaces the full set of grants on the target object on every apply.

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
| [databricks_grants.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/grants) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| grants | (Required) List of grants. Each entry specifies a principal and a list of privileges. | `list(object({ principal = string, privileges = list(string) }))` | n/a | yes |
| catalog | (Optional) Name of the catalog to grant privileges on. | `string` | `null` | no |
| schema | (Optional) Fully qualified name of the schema to grant privileges on (e.g. catalog.schema). | `string` | `null` | no |
| external\_location | (Optional) Name of the external location to grant privileges on. | `string` | `null` | no |
| storage\_credential | (Optional) Name of the storage credential to grant privileges on. | `string` | `null` | no |
| volume | (Optional) Fully qualified name of the volume to grant privileges on. | `string` | `null` | no |
| table | (Optional) Fully qualified name of the table to grant privileges on. | `string` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the grants resource. |

## Usage

### Terragrunt

```hcl
# dev/catalog/financeiro/grants/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//grants?ref=<commit-sha>"
}

inputs = {
  catalog = "dev_financeiro"

  grants = [
    { principal = "domain-financeiro-owners", privileges = ["USE_CATALOG", "CREATE_SCHEMA"] },
    { principal = "databricks-workspace-admins", privileges = ["ALL_PRIVILEGES"] },
  ]
}
```
