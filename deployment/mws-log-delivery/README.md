# mws-log-delivery

Provisions a Databricks MWS log delivery configuration. Each instance of this module creates a single delivery configuration for one log type (either `AUDIT_LOGS` or `BILLABLE_USAGE`).

Requires a credentials configuration and a storage configuration created by the `mws-credentials` and `mws-storage-configuration` modules respectively.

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
| [databricks_mws_log_delivery.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/mws_log_delivery) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| config\_name | (Required) Name of the log delivery configuration. | `string` | n/a | yes |
| log\_type | (Required) Type of log delivery. Valid values: `AUDIT_LOGS`, `BILLABLE_USAGE`. | `string` | n/a | yes |
| output\_format | (Required) Output format for the log delivery. Valid values: `JSON`, `CSV`. | `string` | n/a | yes |
| credentials\_id | (Required) ID of the MWS credentials configuration. | `string` | n/a | yes |
| storage\_configuration\_id | (Required) ID of the MWS storage configuration. | `string` | n/a | yes |
| delivery\_path\_prefix | (Required) Prefix for the delivery path in the S3 bucket. | `string` | n/a | yes |
| status | (Optional) Status of the log delivery configuration. Valid values: `ENABLED`, `DISABLED`. | `string` | `"ENABLED"` | no |
| workspace\_ids | (Optional) List of workspace IDs to filter log delivery. If empty, logs are delivered to all workspaces. | `list(number)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| config\_id | ID of the log delivery configuration. |
| config\_name | Name of the log delivery configuration. |

## Usage

### Terragrunt

The example below shows two instances of this module: one for audit logs and one for billable usage. Both share the same credentials and storage configuration via `dependency` blocks.

```hcl
# global/account/mws-log-delivery-audit/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}

dependency "credentials" {
  config_path = "../mws-credentials"
}

dependency "storage" {
  config_path = "../mws-storage-configuration"
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//mws-log-delivery?ref=<commit-sha>"
}

inputs = {
  config_name              = "my-platform-audit-log-delivery"
  log_type                 = "AUDIT_LOGS"
  output_format            = "JSON"
  credentials_id           = dependency.credentials.outputs.credentials_id
  storage_configuration_id = dependency.storage.outputs.storage_configuration_id
  delivery_path_prefix     = "databricks-audit"
}
```

```hcl
# global/account/mws-log-delivery-billable-usage/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}

dependency "credentials" {
  config_path = "../mws-credentials"
}

dependency "storage" {
  config_path = "../mws-storage-configuration"
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//mws-log-delivery?ref=<commit-sha>"
}

inputs = {
  config_name              = "my-platform-billable-usage-delivery"
  log_type                 = "BILLABLE_USAGE"
  output_format            = "CSV"
  credentials_id           = dependency.credentials.outputs.credentials_id
  storage_configuration_id = dependency.storage.outputs.storage_configuration_id
  delivery_path_prefix     = "databricks-billable-usage"
}
```
