resource "databricks_cluster_policy" "this" {
  name                  = var.name
  definition            = var.definition
  max_clusters_per_user = var.max_clusters_per_user
}
