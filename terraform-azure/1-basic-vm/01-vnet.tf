locals {
  location = "australiacentral"
}

resource "azurerm_resource_group" "this" {
  location = local.location
  name     = "1-basic-vm"
}

resource "azurerm_virtual_network" "this" {
  name                = "basic-vm-1"
  address_space       = ["10.0.0.0/16"]
  location            = local.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_subnet" "apps" {
  name                 = "apps"
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.0.0.0/21"] # 10.0.0.0 to 10.0.7.255
}

resource "azurerm_subnet" "bastion" {
  name                 = "AzureBastionSubnet" # This is a special name for Azure Bastion service
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name
  address_prefixes     = ["10.0.8.0/21"] # 10.0.8.0 to 10.0.15.255
}


