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

module "rg" {
  source = "D:/Azure/Terraform/LAB12/Terraform_Module/Ressource-group"
}

module "storage" {
  source = "<location-of-module-files"
}
