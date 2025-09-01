output "created_m2m_client_id" {
  value       = auth0_client.m2m_app.client_id
  description = "Client ID of the M2M app created by Terraform"
}

output "created_m2m_client_name" {
  value       = auth0_client.m2m_app.name
  description = "Name of the M2M app created by Terraform"
}

output "custom_db_connection_name" {
  value       = auth0_connection.custom_db.name
  description = "Name of the created Custom DB connection"
}
