terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.72.0"
    }
  }
}

provider "azurerm" {
  subscription_id = "b5d532e2-e07f-437d-a41c-162b6411cf85 "
  features {}
}


resource "azurerm_resource_group" "rg1" {
    name     = "var.rg_07"
    location = "var.location"

}