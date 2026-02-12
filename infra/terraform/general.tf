# Simula recursos reais usando terraform_data (nao precisa de cloud provider)
# No Autoritas real, isso seria azurerm_resource_group, azurerm_container_app, etc.

resource "terraform_data" "resource_group" {
  input = {
    name     = local.name.resource_group
    location = var.resource_location
    tags     = var.tags
  }
}

resource "terraform_data" "container_app_environment" {
  input = {
    name     = local.name.container_app_environment
    location = var.resource_location
  }
}

resource "terraform_data" "container_app_web" {
  input = {
    name = "${var.resource_prefix}-${var.resource_environment}-ca-${var.resource_subject}-web"
    environment_variables = {
      NEXTAUTH_URL         = local.urls.portal
      NEXTAUTH_SECRET      = var.app_secret
      NEXT_PUBLIC_API_URL  = "${local.urls.api}/"
      KEYCLOAK_ISSUER      = "https://auth${local.environment_suffix}.${var.domain_name}/realms/autoritas-platform"
    }
  }
}

# === OUTPUTS ===

output "environment" {
  value = var.resource_environment
}

output "resource_names" {
  description = "Nomes dos recursos gerados (pattern: prefix-env-type-subject)"
  value = {
    resource_group            = local.name.resource_group
    container_app_environment = local.name.container_app_environment
    key_vault                 = local.name.key_vault
    log_analytics             = local.name.log_analytics
  }
}

output "urls" {
  description = "URLs geradas - PRD fica sem sufixo -prd"
  value       = local.urls
}

output "container_app_env_vars" {
  description = "Variaveis de ambiente do container app (simula o que vai no Container App real)"
  value       = terraform_data.container_app_web.input.environment_variables
  sensitive   = true
}
