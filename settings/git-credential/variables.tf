variable "git_provider" {
  type        = string
  description = "(Required) Git provider. Valid values: gitHub, gitHubEnterprise, bitbucketCloud, bitbucketServer, azureDevOpsServices, gitLab, gitLabEnterpriseEdition, awsCodeCommit."
}

variable "git_username" {
  type        = string
  description = "(Required) Username for the Git provider."
}

variable "personal_access_token" {
  type        = string
  sensitive   = true
  description = "(Required) Personal access token or app password for the Git provider."
}

variable "force" {
  type        = bool
  default     = true
  description = "(Optional) Whether to overwrite an existing Git credential."
}
