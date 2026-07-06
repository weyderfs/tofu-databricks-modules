output "id" {
  value = databricks_sql_endpoint.this.id
}

output "name" {
  value = databricks_sql_endpoint.this.name
}

output "jdbc_url" {
  value = databricks_sql_endpoint.this.jdbc_url
}

output "odbc_params" {
  value = databricks_sql_endpoint.this.odbc_params
}
