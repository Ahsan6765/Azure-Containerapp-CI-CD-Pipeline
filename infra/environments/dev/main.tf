#================================================
# Resource Group Module
#================================================
module "resource_group" {
  source   = "../../modules/resource_group"
  rg_name  = var.rg_name
  location = var.location
}



#================================================
# Azure Container Registry Module
#================================================
module "acr" {
  source              = "../../modules/acr"
  acr_name            = var.acr_name
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  acr_image_name      = var.acr_image_name
  acr_image_tag       = var.acr_image_tag
}




#================================================
# Azure Cosmosdb_mongo Module
#================================================

module "cosmosdb_mongo" {
  source              = "../../modules/cosmosdb_mongo"
  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  depends_on          = [module.resource_group]


  account_name        = "dev-mongo-account"
  database_name       = "devdb"
  database_throughput = 400

  collection_name       = "users"
  collection_throughput = 400
}



# #================================================
# # User-Assigned Managed Identity (for Container App)
# #================================================
resource "azurerm_user_assigned_identity" "container_identity" {
  name                = "${var.environment}-container-identity"
  location            = var.location
  resource_group_name = module.resource_group.resource_group_name
}



#================================================
# Key Vault Module
#================================================
data "azurerm_client_config" "current" {}

module "key_vault" {
  source = "../../modules/key_vault"

  key_vault_name                = "${var.environment}-kv-app"
  location                      = var.location
  resource_group_name           = module.resource_group.resource_group_name
  sku_name                      = "standard"
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  public_network_access_enabled = true

  enable_rbac_access = false
  object_id          = data.azurerm_client_config.current.object_id
  depends_on         = [module.resource_group]

  # access_policies = [
  #   {
  #     tenant_id = data.azurerm_client_config.current.tenant_id
  #     object_id = data.azurerm_client_config.current.object_id

  #     key_permissions = [
  #       "Get", "List", "Create", "Update", "Delete", "Recover", "Backup", "Restore"
  #     ]
  #     secret_permissions = [
  #       "Get", "List", "Set", "Delete", "Recover", "Backup", "Restore"
  #     ]
  #     certificate_permissions = [
  #       "Get", "List", "Create", "Update", "Delete", "Import", "Recover", "Backup", "Restore"
  #     ]
  #   }
  # ]
}



#================================================
# Container App Environment Module
#================================================
module "container_app_env" {
  source                 = "../../modules/container_app_env"
  container_app_env_name = var.container_app_env_name
  resource_group_name    = module.resource_group.resource_group_name
  location               = var.location
  depends_on             = [module.key_vault]
}


# #  ================================================
# #  Container App Module
# #  ================================================
module "container_app" {
  source               = "../../modules/container_app"
  container_app_name   = var.container_app_name
  resource_group_name  = module.resource_group.resource_group_name
  location             = var.location
  container_app_env_id = module.container_app_env.container_app_env_id

  acr_id           = module.acr.acr_id
  acr_login_server = module.acr.acr_login_server
  acr_image_name   = var.acr_image_name
  acr_image_tag    = var.acr_image_tag

  # Pass the user-assigned identity to the module
  user_assigned_identity_id           = azurerm_user_assigned_identity.container_identity.id
  user_assigned_identity_principal_id = azurerm_user_assigned_identity.container_identity.principal_id


  # Make sure container app waits for ACR pull permission
  # depends_on = [
  #   azurerm_role_assignment.acr_pull
  # ]
}





