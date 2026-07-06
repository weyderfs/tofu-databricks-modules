# service-principal

Provisions a Databricks service principal and, optionally, an OAuth secret for it. The secret can be disabled when the service principal uses an external identity provider (OIDC).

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
| [databricks_service_principal.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/service_principal) | resource |
| [databricks_service_principal_secret.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/service_principal_secret) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| display\_name | (Required) Display name of the service principal. | `string` | n/a | yes |
| create\_secret | (Optional) Whether to create an OAuth secret for the service principal. | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | Internal ID of the service principal. |
| application\_id | Application (client) ID of the service principal. |
| secret | OAuth secret value. Sensitive. Null when create\_secret is false. |

## Usage

### Terragrunt

```hcl
# dev/service-principal/cicd/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//service-principal?ref=<commit-sha>"
}

inputs = {
  display_name  = "my-platform-dev-sp-cicd"
  create_secret = true
}
```
