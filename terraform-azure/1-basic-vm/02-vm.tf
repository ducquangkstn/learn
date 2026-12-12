resource "azurerm_network_security_group" "vm" {
  name                = "1-basic-vm-sg"
  location            = local.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_network_interface" "vm" {
  name                = "1-basic-vm-nic"
  location            = local.location
  resource_group_name = azurerm_resource_group.this.name

  ip_configuration {
    name                          = "1-basic-vm-nic-v2"
    subnet_id                     = azurerm_subnet.apps.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_network_interface_security_group_association" "vm" {
  network_interface_id      = azurerm_network_interface.vm.id
  network_security_group_id = azurerm_network_security_group.vm.id
}

resource "azurerm_linux_virtual_machine" "vm" {
  name                  = "1-basic-vm"
  location              = azurerm_resource_group.this.location
  resource_group_name   = azurerm_resource_group.this.name
  network_interface_ids = [azurerm_network_interface.vm.id]
  size                  = "Standard_D2s_v6"

  os_disk {
    name                 = "myOsDisk"
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
    disk_size_gb         = 30
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  computer_name  = "mytestvm"
  admin_username = "ubuntu"

  admin_ssh_key {
    username   = "ubuntu"
    public_key = file("${path.module}/../ubuntu-thinkpad-2026-09.pub")
  }
}
