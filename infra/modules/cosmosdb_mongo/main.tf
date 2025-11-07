resource "azurerm_cosmosdb_account" "mongo_account" {
  name                = var.account_name
  location            = var.location
  resource_group_name = var.resource_group_name
  offer_type          = "Standard"
  kind                = "MongoDB"

  consistency_policy {
    consistency_level = "Session"
  }

  geo_location {
    location          = var.location
    failover_priority = 0
  }
}

resource "azurerm_cosmosdb_mongo_database" "mongo_db" {
  name                = var.database_name
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.mongo_account.name
  throughput          = var.database_throughput
}

# Optional: MongoDB collection (you can extend later)
resource "azurerm_cosmosdb_mongo_collection" "mongo_collection" {
  name                = var.collection_name
  resource_group_name = var.resource_group_name
  account_name        = azurerm_cosmosdb_account.mongo_account.name
  database_name       = azurerm_cosmosdb_mongo_database.mongo_db.name

  default_ttl_seconds = -1
  throughput          = var.collection_throughput

  index {
    keys   = ["_id"]
    unique = true
  }
}
