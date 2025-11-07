resource "azurerm_key_vault" "kv" {
  name                        = var.key_vault_name
  location                    = var.location
  resource_group_name         = var.resource_group_name
  tenant_id                   = var.tenant_id
  sku_name                    = var.sku_name
  public_network_access_enabled = var.public_network_access_enabled
  soft_delete_retention_days  = 7
  purge_protection_enabled    = true
  enable_rbac_authorization   = var.enable_rbac_access
}

resource "azurerm_key_vault_access_policy" "policy" {
  count        = length(var.access_policies)
  key_vault_id = azurerm_key_vault.kv.id

  tenant_id = var.access_policies[count.index].tenant_id
  object_id = var.access_policies[count.index].object_id

  key_permissions         = var.access_policies[count.index].key_permissions
  secret_permissions      = var.access_policies[count.index].secret_permissions
  certificate_permissions = var.access_policies[count.index].certificate_permissions
}
