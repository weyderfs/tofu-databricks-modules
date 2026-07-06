resource "databricks_sql_endpoint" "this" {
  name                      = var.name
  cluster_size              = var.cluster_size
  warehouse_type            = var.warehouse_type
  max_num_clusters          = var.max_num_clusters
  min_num_clusters          = var.min_num_clusters
  auto_stop_mins            = var.auto_stop_mins
  enable_photon             = var.enable_photon
  enable_serverless_compute = var.enable_serverless_compute

  spot_instance_policy = var.spot_instance_policy

  dynamic "tags" {
    for_each = length(var.tags) > 0 ? [1] : []
    content {
      dynamic "custom_tags" {
        for_each = var.tags
        content {
          key   = custom_tags.value.key
          value = custom_tags.value.value
        }
      }
    }
  }
}
