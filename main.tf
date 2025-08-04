provider "azurerm" {
  features {}
  subscription_id = "AQUI-VA-ID-SUBSCRIPCIÓN"
}

module "resource_group" {
  source   = "./modules/resource_group"
  name     = "demo-datalake-rg"
  location = "eastus2"
}

module "data_lake" {
  source              = "./modules/data_lake"
  name                = "demodatalake${random_integer.suffix.result}"
  resource_group_name = module.resource_group.resource_group_name
  location            = "eastus2"
}

resource "random_integer" "suffix" {
  min = 10000
  max = 99999
}