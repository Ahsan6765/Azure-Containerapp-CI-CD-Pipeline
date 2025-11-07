variable "rg_name" {}
variable "location" {}
variable "acr_name" {}
variable "container_app_env_name" {}
variable "container_app_name" {}
variable "acr_image_name" {}
variable "acr_image_tag" {}
# variable "environment" {
#   description = "The environment name (e.g., dev, stage, prod)"
#   type        = string
# }
variable "environment" {
  description = "The deployment environment (dev, prod, etc.)"
  type        = string
  default     = "dev"
}




# Cosmos DB Mongo Variables - Dev Environment
variable "cosmos_account_name" {}
variable "cosmos_rg_name" {}
variable "cosmos_location" {}
variable "cosmos_offer_type" {}
variable "cosmos_kind" {}
variable "cosmos_enable_free_tier" {}
