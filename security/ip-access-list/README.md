# ip-access-list

Provisions a Databricks workspace IP access list, allowing or blocking specific IP addresses or CIDR ranges.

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
| [databricks_ip_access_list.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/ip_access_list) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| label | (Required) Human-readable label for the IP access list. | `string` | n/a | yes |
| list\_type | (Required) Type of IP access list. Valid values: ALLOW, BLOCK. | `string` | n/a | yes |
| ip\_addresses | (Required) List of IP addresses or CIDR blocks. | `list(string)` | n/a | yes |
| enabled | (Optional) Whether the IP access list is enabled. | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the IP access list. |
| label | Label of the IP access list. |

## Usage

### Terragrunt

```hcl
# prd/ip-access-list/allowed/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//ip-access-list?ref=<commit-sha>"
}

inputs = {
  label     = "my-platform-prd-allowed-ips"
  list_type = "ALLOW"
  ip_addresses = [
    "203.0.113.0/24",
    "198.51.100.42/32",
  ]
}
```
