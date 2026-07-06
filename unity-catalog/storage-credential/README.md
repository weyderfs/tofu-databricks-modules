# storage-credential

Provisions a Databricks Unity Catalog storage credential backed by an AWS IAM role. Used to authorize Databricks to access S3 buckets for external locations and managed storage.

Storage credentials are metastore-wide (visible in every workspace assigned to the metastore). This module supports both **workspace-level** and **account-level** providers. When using an account-level provider, `metastore_id` and `workspace_id` must be provided.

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
| [databricks_storage_credential.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/storage_credential) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | (Required) Name of the storage credential. | `string` | n/a | yes |
| role\_arn | (Required) ARN of the AWS IAM role for the storage credential. | `string` | n/a | yes |
| comment | (Optional) Free-form text describing the storage credential. | `string` | `null` | no |
| owner | (Optional) Principal (user email or group display name) that owns the storage credential. When `null`, ownership is left unchanged. | `string` | `null` | no |
| metastore\_id | (Optional) Metastore ID. Required when using an account-level provider; ignored when using a workspace-level provider. | `string` | `null` | no |
| workspace\_id | (Optional) Workspace ID that owns the resource lifecycle. Required when using an account-level provider (via `provider_config`); ignored when using a workspace-level provider. | `string` | `null` | no |
| skip\_validation | (Optional) Whether to skip validation of the storage credential on creation. | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the storage credential. |
| name | Name of the storage credential. |

## Usage

### Terragrunt — account-level provider (recommended for metastore-wide credentials)

```hcl
# global/account/unity-catalog/storage-credential/terragrunt.hcl

locals {
  account = read_terragrunt_config(find_in_parent_folders("account.hcl"))
  env     = read_terragrunt_config("${get_terragrunt_dir()}/../../../../prd/environment.hcl")
}

terraform {
  source = "git::https://github.com/weyderfs/tofu-databricks-modules.git//unity-catalog/storage-credential"
}

inputs = {
  name         = "my-platform-uc-storage-credential"
  role_arn     = "arn:aws:iam::123456789012:role/my-platform-uc-storage-credential"
  metastore_id = local.account.locals.metastore_id
  workspace_id = local.env.locals.workspace_id
  owner        = "metastore-admins"
}

include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "provider" {
  path   = find_in_parent_folders("_provider_account.hcl")
  expose = true
}
```

### Terragrunt — workspace-level provider

```hcl
terraform {
  source = "git::https://github.com/weyderfs/tofu-databricks-modules.git//unity-catalog/storage-credential"
}

inputs = {
  name     = "my-platform-uc-storage-credential"
  role_arn = "arn:aws:iam::123456789012:role/my-platform-uc-storage-credential"
}

include "root" {
  path = find_in_parent_folders("root.hcl")
}

include "provider" {
  path   = find_in_parent_folders("_provider.hcl")
  expose = true
}
```
