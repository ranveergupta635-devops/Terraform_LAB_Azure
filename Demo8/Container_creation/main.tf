terraform {
  backend "azurerm" {
    resource_group_name  = "rg07"
    storage_account_name = "ranveerstorage123"
    container_name       = "ranvicontainer"
    key                  = "ranvicontainer.tfstate"
  }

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

resource "azurerm_resource_group" "rg1" {
  name     = "rg07"
  location = "eastus"
}

resource "azurerm_storage_account" "ranveerstorage123" {
  name                     = "ranveerstorage123"
  resource_group_name      = azurerm_resource_group.rg1.name
  location                 = azurerm_resource_group.rg1.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

}

resource "azurerm_storage_container" "ranvicontainer" {
  name                  = "ranvicontainer"
  storage_account_id    = azurerm_storage_account.ranveerstorage123.id
  container_access_type = "private"
}