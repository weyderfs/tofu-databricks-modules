# sql-warehouse

Provisions a single Databricks SQL warehouse (SQL endpoint). Instantiate this module once per warehouse.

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
| [databricks_sql_endpoint.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/sql_endpoint) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Name of the SQL warehouse. | `string` | n/a | yes |
| cluster\_size | (Required) Size of the SQL warehouse cluster. Valid values: 2X-Small, X-Small, Small, Medium, Large, X-Large, 2X-Large, 3X-Large, 4X-Large. | `string` | n/a | yes |
| warehouse\_type | (Optional) Warehouse type. Valid values: SERVERLESS, PRO, CLASSIC. | `string` | `"SERVERLESS"` | no |
| max\_num\_clusters | (Optional) Maximum number of clusters for multi-cluster warehouses. | `number` | `1` | no |
| min\_num\_clusters | (Optional) Minimum number of clusters for multi-cluster warehouses. | `number` | `1` | no |
| auto\_stop\_mins | (Optional) Minutes of inactivity before the warehouse auto-stops. | `number` | `10` | no |
| enable\_photon | (Optional) Whether to enable Photon query engine. | `bool` | `true` | no |
| spot\_instance\_policy | (Optional) Spot instance policy. Valid values: COST_OPTIMIZED, RELIABILITY_OPTIMIZED. Not applicable to SERVERLESS warehouses. | `string` | `null` | no |
| tags | (Optional) List of custom tags to apply to the SQL warehouse. | `list(object({ key = string, value = string }))` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the SQL warehouse. |
| name | Name of the SQL warehouse. |
| jdbc\_url | JDBC connection URL for the SQL warehouse. |
| odbc\_params | ODBC connection parameters for the SQL warehouse. |

## Usage

### Terragrunt

```hcl
# dev/sql-warehouse/main/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//sql-warehouse?ref=<commit-sha>"
}

inputs = {
  name         = "my-platform-dev-warehouse"
  cluster_size = "X-Small"

  tags = [
    { key = "env",        value = "dev" },
    { key = "managed_by", value = "terragrunt" },
  ]
}
```
