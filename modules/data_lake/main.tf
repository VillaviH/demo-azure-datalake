// Módulo para crear una cuenta de almacenamiento tipo Data Lake Gen2
resource "azurerm_storage_account" "this" {
  name                     = var.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  is_hns_enabled           = true // Habilita Data Lake Gen2
}

output "storage_account_name" {
  value = azurerm_storage_account.this.name
}
