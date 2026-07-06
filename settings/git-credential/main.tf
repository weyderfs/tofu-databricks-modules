resource "databricks_git_credential" "this" {
  git_provider          = var.git_provider
  git_username          = var.git_username
  personal_access_token = var.personal_access_token
  force                 = var.force
}
