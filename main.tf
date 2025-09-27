terraform {
  backend "azurerm" {
    resource_group_name  = "rg-ss"
    storage_account_name = "ssramu"
    container_name       = "sscon1"
    key                  = "pipeline.tfstate"
  }
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.46.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "85bce315-2d40-4002-a3d1-b7f28202855c"
  # Configuration options
}
resource "azurerm_resource_group" "rg" {
  name     = "dev-rg-001"
  location = "West Europe"
}
