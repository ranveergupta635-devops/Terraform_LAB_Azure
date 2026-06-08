terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.66.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "b5d532e2-e07f-437d-a41c-162b6411cf85"
  features {}
}

resource "azurerm_resource_group" "rg7" {
  name     = "rg07"
  location = "eastus"
}

resource "azurerm_storage_account" "ranveerstorage123" {
  name                     = "ranveerstorage123"
  resource_group_name      = azurerm_resource_group.rg7.name
  location                 = azurerm_resource_group.rg7.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

}

resource "azurerm_storage_container" "ranvicontainer" {
  name                  = "ranvicontainer"
  storage_account_id    = azurerm_storage_account.rg7.id
  container_access_type = "private"
}