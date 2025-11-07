
variable "key_vault_name" {
  type        = string
  description = "The name of the Key Vault"
}

variable "location" {
  type        = string
  description = "Azure region where Key Vault will be deployed"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "tenant_id" {
  type        = string
  description = "Azure tenant ID"
}

variable "sku_name" {
  type        = string
  default     = "standard"
}

variable "public_network_access_enabled" {
  type    = bool
  default = true
}

variable "enable_rbac_access" {
  type    = bool
  default = false
}

variable "object_id" {
  type        = string
  description = "Object ID for access policy"
}

variable "access_policies" {
  description = "List of access policy objects"
  type = list(object({
    tenant_id              = string
    object_id              = string
    key_permissions        = list(string)
    secret_permissions     = list(string)
    certificate_permissions = list(string)
  }))
  default = []
}
