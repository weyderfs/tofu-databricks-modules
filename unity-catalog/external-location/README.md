# external-location

Provisions a Databricks Unity Catalog external location, associating an S3 path with a storage credential.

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
| [databricks_external_location.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/external_location) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Name of the external location. | `string` | n/a | yes |
| url | (Required) S3 URL for the external location (e.g. s3://bucket-name/path). | `string` | n/a | yes |
| credential\_name | (Required) Name of the storage credential used by this external location. | `string` | n/a | yes |
| comment | (Optional) Free-form text describing the external location. | `string` | `null` | no |
| owner | (Optional) Username, group name, or service principal application_id that owns the external location. Defaults to the identity that created the resource. | `string` | `null` | no |
| force\_destroy | (Optional) Whether to force deletion of the external location even if it contains data. | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the external location. |
| name | Name of the external location. |

## Usage

### Terragrunt

```hcl
# dev/external-location/datalake/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

dependency "storage_credential" {
  config_path = "../storage-credential"
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//external-location?ref=<commit-sha>"
}

inputs = {
  name            = "my-platform-dev-datalake"
  url             = "s3://my-platform-datalake-dev"
  credential_name = dependency.storage_credential.outputs.name
}
```
