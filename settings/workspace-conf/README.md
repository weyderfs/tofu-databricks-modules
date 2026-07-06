# workspace-conf

Manages Databricks workspace-level configuration settings as a key-value map. This resource is a singleton — only one instance should exist per workspace.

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
| [databricks_workspace_conf.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/workspace_conf) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| custom\_config | (Required) Key-value map of workspace configuration settings. | `map(string)` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the workspace conf resource. |

## Usage

### Terragrunt

```hcl
# dev/workspace-conf/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//workspace-conf?ref=<commit-sha>"
}

inputs = {
  custom_config = {
    "enableDbfsFileBrowser"  = "false"
    "enableTokensConfig"     = "true"
    "enableVerboseAuditLogs" = "true"
    "enableResultCaching"    = "true"
  }
}
```
