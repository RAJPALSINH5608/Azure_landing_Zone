variable "vms" {
  type = map(any)
}

data "azurerm_subnet" "subnet_data" {
  for_each             = var.vms
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.subnet_rg_name
}
resource "azurerm_public_ip" "pip" {
  for_each            = var.vms
  name                = each.value.pip_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  allocation_method   = "Static"
}

resource "azurerm_network_interface" "znic" {
  depends_on = [ azurerm_public_ip.pip ]
  for_each            = var.vms
  name                = each.value.nic_name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  ip_configuration {
    name                          = each.value.ip_name
    subnet_id                     = data.azurerm_subnet.subnet_data[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "rvm" {
  for_each              = var.vms
  name                  = each.value.vm_name
  resource_group_name   = each.value.rg_name
  location              = each.value.location
  size                  = each.value.vm_size
  admin_username        = "adminuser"
  admin_password        = "P@$$w0rd1234!"
  disable_password_authentication = false
  network_interface_ids = [azurerm_network_interface.znic[each.key].id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"

  }
}
