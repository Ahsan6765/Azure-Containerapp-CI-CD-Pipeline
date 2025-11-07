

# Assign AcrPull role to the Container App's system-assigned identity
resource "azurerm_role_assignment" "acr_pull" {
  scope                = var.acr_id
  # scope                = azurerm_container_registry.acr.id

  role_definition_name = "AcrPull"
  principal_id         = var.user_assigned_identity_principal_id

}
resource "azurerm_container_app" "app" {
  name                         = var.container_app_name
  resource_group_name          = var.resource_group_name
  container_app_environment_id = var.container_app_env_id
  revision_mode                = "Single"

  identity {
    type         = "UserAssigned"
    identity_ids = [var.user_assigned_identity_id]
  }
  registry {
    server   = var.acr_login_server
    identity = var.user_assigned_identity_id
  }

  ingress {
    external_enabled           = true
    allow_insecure_connections = false
    target_port                = 3000

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  template {
    min_replicas = 0
    max_replicas = 10

    container {
      name = "app"
      # image  = "${azurerm_container_registry.acr.login_server}/myapp:latest"
      # image = "${var.acr_login_server}/myimage:latest"
      image = "${var.acr_login_server}/${var.acr_image_name}:${var.acr_image_tag}"


      cpu    = 0.5
      memory = "1Gi"
    }
  }

  # Make sure the app only deploys after it has ACR pull permissions
  depends_on = [azurerm_role_assignment.acr_pull]
}









