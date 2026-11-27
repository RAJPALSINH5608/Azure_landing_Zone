rgs = {
  rg1 = {
    name     = "rajpalrg008"
    location = "centralus"
  }
  rg2 = {
    name     = "rajpalrg009"
    location = "centralus"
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
    location                 = "centralus"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnet_map = {
  vnet = {
    name                = "procvnet009"
    location            = "centralus"
    resource_group_name = "rajpalrg008"
    address_space       = ["10.168.0.0/16"]

  }
}

subnets_map = {
  subnet1 = {
    name             = "backend-subnet"
    rg_name          = "rajpalrg008"
    vnet_name        = "procvnet009"
    address_prefixes = ["10.168.0.0/20"]
  }
  subnet2 = {
    name             = "frontend-subnet"
    rg_name          = "rajpalrg008"
    vnet_name        = "procvnet009"
    address_prefixes = ["10.168.16.0/20"]
  }

}

vms = {
  vm1 = {
    subnet_name    = "frontend-subnet"
    vnet_name      = "procvnet009"
    subnet_rg_name = "rajpalrg008"
    pip_name       = "pip"
    rg_name        = "rajpalrg008"
    location       = "centralus"
    nic_name       = "rcnic1"
    ip_name        = "rpip"
    vm_name        = "macikes"
    vm_size        = "Standard_D2ds_v7"
  }

  vm2 = {
    subnet_name    = "backend-subnet"
    vnet_name      = "procvnet009"
    subnet_rg_name = "rajpalrg008"
    pip_name       = "pip"
    rg_name        = "rajpalrg008"
    location       = "centralus"
    nic_name       = "rcnic2"
    ip_name        = "rpip"
    vm_name        = "macikes1"
    vm_size        = "Standard_D2ds_v7"
  }

}
