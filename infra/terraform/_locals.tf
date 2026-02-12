locals {
  # Mesmo pattern do Autoritas: prefix-environment-@-subject
  template = {
    resource = "${var.resource_prefix}-${var.resource_environment}-@-${var.resource_subject}"
  }
  name = {
    resource_group            = replace(local.template.resource, "@", "rg")
    container_app_environment = replace(local.template.resource, "@", "cae")
    log_analytics             = replace(local.template.resource, "@", "log")
    key_vault                 = replace(local.template.resource, "@", "kv")
  }

  # Pattern de URL - remove "-prd" para producao (igual ao Trisky/Autoritas)
  environment_suffix = replace("-${var.resource_environment}", "-prd", "")

  urls = {
    portal = "https://${var.app_url_cname}${local.environment_suffix}.${var.domain_name}"
    admin  = "https://${var.admin_url_cname}${local.environment_suffix}.${var.domain_name}"
    api    = "https://${var.api_url_cname}${local.environment_suffix}.${var.domain_name}"
  }
}
