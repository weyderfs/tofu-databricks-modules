# git-credential

Provisions a Databricks workspace Git credential for repository integration.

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
| [databricks_git_credential.this](https://registry.terraform.io/providers/databricks/databricks/latest/docs/resources/git_credential) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| git\_provider | (Required) Git provider. Valid values: gitHub, gitHubEnterprise, bitbucketCloud, bitbucketServer, azureDevOpsServices, gitLab, gitLabEnterpriseEdition, awsCodeCommit. | `string` | n/a | yes |
| git\_username | (Required) Username for the Git provider. | `string` | n/a | yes |
| personal\_access\_token | (Required) Personal access token or app password for the Git provider. | `string` | n/a | yes |
| force | (Optional) Whether to overwrite an existing Git credential. | `bool` | `true` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | ID of the Git credential. |

## Usage

### Terragrunt

```hcl
# dev/git-credential/terragrunt.hcl

include "root" {
  path = find_in_parent_folders()
}

include "provider" {
  path   = find_in_parent_folders("_provider_workspace.hcl")
  expose = true
}

terraform {
  source = "git::ssh://git@github.com/weyderfs/tofu-databricks-modules.git//git-credential?ref=<commit-sha>"
}

inputs = {
  git_provider          = "gitHub"
  git_username          = get_env("GITHUB_USERNAME")
  personal_access_token = get_env("GITHUB_TOKEN")
}
```
