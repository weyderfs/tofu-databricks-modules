output "id" {
  value       = databricks_group.this.id
  description = "Internal ID of the group."
}

output "display_name" {
  value       = databricks_group.this.display_name
  description = "Display name of the group."
}

output "member_ids" {
  value = concat(
    [for m in databricks_group_member.user : m.member_id],
    [for m in databricks_group_member.service_principal : m.member_id],
  )
  description = "Internal IDs of all group members (users and service principals)."
}
