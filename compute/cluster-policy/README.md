# cluster-policy

Provisions a single Databricks cluster policy. Each instance of this module creates one `databricks_cluster_policy` resource. The policy definition is fully controlled by the caller.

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
| [databricks_cluster_policy.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/cluster_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Name of the cluster policy. | `string` | n/a | yes |
| definition | (Required) Policy definition as a JSON string. | `string` | n/a | yes |
| max\_clusters\_per\_user | (Optional) Maximum number of clusters allowed per user. Null means no limit. | `number` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the cluster policy. |
| name | Name of the cluster policy. |

## Usage

### Terragrunt

Instantiate this module once per policy. The `definition` is built with `jsonencode()` in the caller, keeping all environment-specific values out of the module.

```hcl
# dev/cluster-policy/interactive/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//cluster-policy?ref=<commit-sha>"
}

inputs = {
  name = "my-platform-dev-interactive"

  definition = jsonencode({
    "data_security_mode"      = { type = "fixed", value = "USER_ISOLATION" }
    "autoscale.min_workers"   = { type = "fixed", value = 1 }
    "autoscale.max_workers"   = { type = "fixed", value = 4 }
    "autotermination_minutes" = { type = "fixed", value = 30 }
    "aws_attributes.availability" = { type = "fixed", value = "SPOT_WITH_FALLBACK" }
    "runtime_engine" = { type = "allowlist", values = ["PHOTON", "STANDARD"], defaultValue = "PHOTON" }
  })
}
```
