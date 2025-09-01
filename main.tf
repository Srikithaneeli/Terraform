###############################################################################
# Create an M2M application and a Custom Database connection with scripts
###############################################################################

# ----------------------------
# M2M (Machine-to-Machine) Application - created by Terraform
# ----------------------------
resource "auth0_client" "m2m_app" {
  name            = "Terraform-M2M-App"
  description     = "Created by Terraform for testing (managed by Terraform)"
  app_type        = "non_interactive"
  grant_types     = ["client_credentials"]
  oidc_conformant = true
}

# Create a client grant so this new M2M app can call the Management API.
resource "auth0_client_grant" "m2m_grant" {
  client_id = auth0_client.m2m_app.id
  audience  = "https://${var.auth0_domain}/api/v2/"
  scopes    = [
    "read:clients",
    "create:clients",
    "update:clients",
    "delete:clients",
    "read:connections",
    "create:connections",
    "update:connections",
    "delete:connections",
    "read:users",
    "create:users",
    "update:users",
    "delete:users"
  ]
}

# ----------------------------
# Custom Database Connection with two basic scripts (login, getByEmail)
# ----------------------------
resource "auth0_connection" "custom_db" {
  name     = "Terraform-CustomDB"
  strategy = "auth0"

  options {
    custom_scripts = {
      login    = file("${path.module}/customdb-scripts/login.js")
      get_user = file("${path.module}/customdb-scripts/get-user.js")
    }

    enabled_database_customization = true
  }
}

resource "auth0_connection_clients" "custom_db_clients" {
  connection_id   = auth0_connection.custom_db.id
  enabled_clients = [auth0_client.m2m_app.id]
}


# ----------------------------
# Example: optional test user as Auth0 native user (not stored in CustomDB)
# ----------------------------
# resource "auth0_user" "test_user" {
#   connection = auth0_connection.custom_db.name
#   email      = "test@example.com"
#   password   = "Password123!"
#   email_verified = true
#   user_metadata = {
#     created_by = "terraform"
#   }
# }
