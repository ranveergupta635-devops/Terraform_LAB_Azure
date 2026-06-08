terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.74.0"
    }
  }
}




resource "azurerm_resource_group" "rg1" {
  name     = var.vm_1
  location = var.eastus

}