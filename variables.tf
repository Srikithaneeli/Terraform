variable "auth0_domain" {
  type        = string
  description = "Auth0 tenant domain (without https), e.g. dev-xxxx.us.auth0.com"
}

variable "auth0_client_id" {
  type        = string
  sensitive   = true
  description = "Client ID of the bootstrap M2M app (used by Terraform)."
}

variable "auth0_client_secret" {
  type        = string
  sensitive   = true
  description = "Client Secret of the bootstrap M2M app (used by Terraform)."
}
