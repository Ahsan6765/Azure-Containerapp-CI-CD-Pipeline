variable "resource_group_name" {
  type        = string
  description = "Resource group where Cosmos DB will be deployed"
}

variable "location" {
  type        = string
  description = "Azure location for Cosmos DB"
}

variable "account_name" {
  type        = string
  description = "Cosmos DB account name"
}

variable "database_name" {
  type        = string
  description = "MongoDB database name"
}

variable "database_throughput" {
  type        = number
  default     = 400
  description = "Throughput for the MongoDB database (RU/s)"
}

variable "collection_name" {
  type        = string
  description = "MongoDB collection name"
}

variable "collection_throughput" {
  type        = number
  default     = 400
  description = "Throughput for the MongoDB collection (RU/s)"
}
