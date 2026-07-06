resource "databricks_budget" "this" {
  display_name = var.name

  alert_configurations {
    time_period        = var.time_period
    trigger_type       = var.trigger_type
    quantity_type      = var.quantity_type
    quantity_threshold = var.quantity_threshold

    action_configurations {
      action_type = var.action_type
      target      = var.alert_email
    }
  }

  filter {
    workspace_id {
      operator = "IN"
      values   = var.workspace_ids
    }

    dynamic "tags" {
      for_each = var.filter_tags
      content {
        key = tags.value.key
        value {
          operator = "IN"
          values   = tags.value.values
        }
      }
    }
  }
}
