
resource "azurerm_storage_account" "sg-01" {

  name                     = "ranveerstorage1"
  resource_group_name      = "rg-7"
  location                 = "West Europe"
  account_tier             = "Standard"
  account_replication_type = "LRS"

}

resource "azurerm_storage_account" "sg-02" {

  name                     = "ranveerstorage12"
  resource_group_name      = "rg-8"
  location                 = "West Europe"
  account_tier             = "Standard"
  account_replication_type = "LRS"

}

resource "azurerm_storage_account" "sg-03" {

  name                     = "ranveerstorage123"
  resource_group_name      = "rg-9"
  location                 = "West Europe"
  account_tier             = "Standard"
  account_replication_type = "LRS"

}