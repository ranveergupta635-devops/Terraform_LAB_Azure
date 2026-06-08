terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.65.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "b5d532e2-e07f-437d-a41c-162b6411cf85"
  features {}
}

resource "azurerm_resource_group" "RG-1" {
  name     = "rg-1"
  location = "North Europe"
}


resource "azurerm_storage_account" "ranveerstorage" {
  depends_on               = [azurerm_resource_group.RG-1]
  name                     = "ranveerstorage"
  resource_group_name      = "rg-1"
  location                 = "North Europe"
  account_tier             = "Standard"
  account_replication_type = "LRS"

}

