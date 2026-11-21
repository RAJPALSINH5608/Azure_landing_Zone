data "azurerm_subnet" "subnet_data" {
  name                 = "procsubnet009"
  virtual_network_name = "procvnet009"
  resource_group_name  = "rajpalrg008"
}