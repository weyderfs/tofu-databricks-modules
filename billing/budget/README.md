# budget

Provisions a single Databricks budget alert configuration. Each instance of this module creates one `databricks_budget` resource. Instantiate this module multiple times to create separate alerts at different thresholds (e.g., warning at 80%, critical at 100%).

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
| [databricks_budget.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/budget) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Display name of the budget. | `string` | n/a | yes |
| quantity\_threshold | (Required) Budget threshold amount in the configured quantity type. | `number` | n/a | yes |
| alert\_email | (Required) Email address to receive budget alert notifications. | `string` | n/a | yes |
| workspace\_ids | (Required) List of workspace IDs to include in the budget filter. | `list(string)` | n/a | yes |
| time\_period | (Optional) Time period for the budget alert. Valid values: `MONTH`. | `string` | `"MONTH"` | no |
| trigger\_type | (Optional) Trigger type for the budget alert. Valid values: `CUMULATIVE_SPENDING_EXCEEDED`. | `string` | `"CUMULATIVE_SPENDING_EXCEEDED"` | no |
| quantity\_type | (Optional) Quantity type for the budget threshold. Valid values: `LIST_PRICE_DOLLARS_USD`. | `string` | `"LIST_PRICE_DOLLARS_USD"` | no |
| action\_type | (Optional) Action type for the budget alert. Valid values: `EMAIL_NOTIFICATION`. | `string` | `"EMAIL_NOTIFICATION"` | no |
| filter\_tags | (Optional) List of tag key/values filters to apply to the budget. | `list(object({ key = string, values = list(string) }))` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| budget\_id | ID of the budget configuration. |
| name | Display name of the budget configuration. |

## Usage

### Terragrunt

The example below creates two budget alerts for the same workspace: one at the full threshold and one at 80% as an early warning.

```hcl
# dev/budget/monthly/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//budget?ref=<commit-sha>"
}

inputs = {
  name               = "my-platform-dev-monthly-budget"
  quantity_threshold = 1000
  alert_email        = "platform@company.com"
  workspace_ids      = ["1234567890"]
}
```

```hcl
# dev/budget/monthly-warning/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//budget?ref=<commit-sha>"
}

inputs = {
  name               = "my-platform-dev-monthly-budget-warning"
  quantity_threshold = 800
  alert_email        = "platform@company.com"
  workspace_ids      = ["1234567890"]
}
```
