terraform {

  backend "azurerm" {
    resource_group_name  = "rg1"
    storage_account_name = "ranveer2435"
    container_name       = "rnconatiner2435"
    key                  = "rnconatiner2435.tfstate"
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





  