terraform {
  required_version = ">= 1.4.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.100.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "ah-db-rg"
    storage_account_name = "tfstate1234512"
    container_name       = "ahsantfstate"
    key                  = "terraform.tfstate"
  }
}
