resource "azurerm_storage_account" "ranveerstorage" {
  depends_on               = [azurerm_resource_group.RG-1]
  name                     = "ranveerstorage"
  resource_group_name      = "rg-1"
  location                 = "North Europe"
  account_tier             = "Standard"
  account_replication_type = "LRS"

}