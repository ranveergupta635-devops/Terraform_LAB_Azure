terraform {

  backend "azurerm" {
    use_cli              = true
    use_azuread_auth     = true
    tenant_id            = "2da454da-2a9a-4b3a-bf76-e6df599d638f"
    storage_account_name = "ranveerstorage2435"
    container_name       = "statefiletf"
    key                  = "myproject.tfstate"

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
  name     = "rg1"
  location = "eastus"
}

resource "azurerm_resource_group" "rg2" {
  name     = "rg2"
  location = "eastus"
}

resource "azurerm_resource_group" "rg3" {
  name     = "rg3"
  location = "eastus"
}

resource "azurerm_resource_group" "rg4" {
  name     = "rg4"
  location = "eastus"
}

resource "azurerm_resource_group" "rg5" {
  name     = "rg5"
  location = "eastus"
}
