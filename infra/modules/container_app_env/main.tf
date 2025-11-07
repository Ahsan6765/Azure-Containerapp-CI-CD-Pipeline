resource "azurerm_container_app_environment" "env" {
  name                = var.container_app_env_name
  resource_group_name = var.resource_group_name
  location            = var.location
}
