# variable "azurerm_container_registry" {}
variable "container_app_name" {}
variable "resource_group_name" {}
variable "location" {}
variable "container_app_env_id" {}
variable "acr_login_server" {}
variable "acr_id" {}
variable "acr_image_name" {}
variable "acr_image_tag" {}
variable "user_assigned_identity_id" {
  type        = string
  description = "The ID of the user-assigned managed identity to attach to the Container App"
}
variable "user_assigned_identity_principal_id" {}

