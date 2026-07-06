resource "databricks_group" "this" {
  display_name               = var.display_name
  external_id                = var.external_id
  allow_cluster_create       = var.allow_cluster_create
  allow_instance_pool_create = var.allow_instance_pool_create
  databricks_sql_access      = var.databricks_sql_access
  workspace_access           = var.workspace_access
  force                      = var.force
}

data "databricks_user" "member" {
  for_each  = toset(var.members)
  user_name = each.value
}

data "databricks_service_principal" "member" {
  for_each       = toset(var.service_principals)
  application_id = each.value
}

resource "databricks_group_member" "user" {
  for_each  = data.databricks_user.member
  group_id  = databricks_group.this.id
  member_id = each.value.id
}

resource "databricks_group_member" "service_principal" {
  for_each  = data.databricks_service_principal.member
  group_id  = databricks_group.this.id
  member_id = each.value.sp_id
}
