rgs = {
  rg1 = {
    name     = "rajpalrg008"
    location = "centralindia"
  }
  rg2 = {
    name     = "rajpalrg009"
    location = "centralindia"
  }
}

st_map = {
  stg1 = {
    name                     = "devp009"
    resource_group_name      = "rajpalrg008"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }

  stg2 = {
    name                     = "devp007"
    resource_group_name      = "rajpalrg009"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnet_map = {
  vnet = {
    name                = "procvnet009"
    location            = "centralindia"
    resource_group_name = "rajpalrg008"
    address_space       = ["10.168.0.0/16"]

  }
}

subnets_map = {
  subnet1 = {
    name             = "procsubnet009"
    rg_name          = "rajpalrg008"
    vnet_name        = "procvnet009"
    address_prefixes = ["10.168.0.0/20"]
} }
