variable "resource_environment" {
  description = "Resources enviroment name (dev, stg, prd)."
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used on resource names."
  type        = string
  default     = "trp"
}

variable "resource_subject" {
  description = "Subject used on resource names."
  type        = string
  default     = "test-app"
}

variable "resource_location" {
  description = "Region name to create the resources."
  type        = string
  default     = "eastus"
}

variable "app_url_cname" {
  description = "CNAME record for the app."
  type        = string
  default     = "portal"
}

variable "admin_url_cname" {
  description = "CNAME record for the admin."
  type        = string
  default     = "admin"
}

variable "api_url_cname" {
  description = "CNAME record for the API."
  type        = string
  default     = "api"
}

variable "domain_name" {
  description = "Domain name."
  type        = string
  default     = "autoritas.com.br"
}

variable "app_secret" {
  description = "Example secret (simula NextAuth secret)."
  type        = string
  sensitive   = true
  default     = "meu-secret-super-seguro"
}

variable "tags" {
  description = "Tags used to categorize the created resources."
  type        = map(string)
  default = {
    project     = "terraform-test"
    managed_by  = "terraform"
  }
}
