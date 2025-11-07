output "cosmosdb_account_name" {
  value = azurerm_cosmosdb_account.mongo_account.name
}

output "cosmosdb_primary_key" {
  value     = azurerm_cosmosdb_account.mongo_account.primary_key
  sensitive = true
}

# output "cosmosdb_connection_strings" {
#   value     = azurerm_cosmosdb_account.mongo_account.connection_strings
#   sensitive = true
# }

output "cosmosdb_database_name" {
  value = azurerm_cosmosdb_mongo_database.mongo_db.name
}
