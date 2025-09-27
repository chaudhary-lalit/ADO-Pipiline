terraform {
    backend "azurerm" {
    # use_oidc             = true                                    # Can also be set via `ARM_USE_OIDC` environment variable.
    # use_azuread_auth     = true                                    # Can also be set via `ARM_USE_AZUREAD` environment variable.
    tenant_id            = "00000000-0000-0000-0000-000000000000"  # Can also be set via `ARM_TENANT_ID` environment variable.
    client_id            = "00000000-0000-0000-0000-000000000000"  # Can also be set via `ARM_CLIENT_ID` environment variable.
    storage_account_name = "ssramu"                              # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
    container_name       = "sscon1"                               # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
    key                  = "dev.terraform.tfstate"                # Can be passed via `-backend-config=`"key=<blob key name>"` in the `init` command.
  }
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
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