output "budget_configuration_id" {
  value = databricks_budget.this.budget_configuration_id
}

output "name" {
  value = databricks_budget.this.display_name
}
