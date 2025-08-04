// Módulo para crear un grupo de recursos en Azure
resource "azurerm_resource_group" "this" {
  name     = var.name
  location = var.location
}

output "resource_group_name" {
  value = azurerm_resource_group.this.name
}
