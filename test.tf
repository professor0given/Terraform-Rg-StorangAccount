terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.65.0"
    }
  }
}

provider "azurerm" {
  features{}
}

resource "azurerm_resource_group" "RG01" {
  name     = "R1"
  location = "Central India"
}

resource "azurerm_storage_account" "SA01" {
  name                     = "saregamapadanisa1"
  resource_group_name      = azurerm_resource_group.RG01.name
  location                 = azurerm_resource_group.RG01.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

}