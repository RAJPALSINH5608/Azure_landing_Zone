resource "azurerm_public_ip" "pip" {
  name                = "pip"
  resource_group_name = "rajpalrg008"
  location            = "centralindia"
  allocation_method   = "Static"

}

resource "azurerm_network_interface" "znic" {
  name                = "znew"
  location            = "centralindia"
  resource_group_name = "rajpalrg008"
  ip_configuration {
    name                          = "ipa"
    subnet_id                     = data.azurerm_subnet.subnet_data.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.pip.id
  }
}

resource "azurerm_windows_virtual_machine" "rvm" {
  name                = "winro"
  resource_group_name = "rajpalrg008"
  location            = "centralindia"
  size                = "Standard_D4_v5"
  admin_username      = "adminuser"
  admin_password      = "P@$$w0rd1234!"
  network_interface_ids = [
    azurerm_network_interface.znic.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }
}
