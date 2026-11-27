module "resource_group" {
  source = "../../modules/Resource_group"
  rgs    = var.rgs
}

module "raj_storage_account" {
  depends_on = [module.resource_group]
  source     = "../../modules/Storage_account"
  sta        = var.st_map
}

module "raj_vnet" {
  depends_on = [module.resource_group]
  source     = "../../modules/V_net"
  vnet       = var.vnet_map
}

module "subnets" {
  depends_on = [module.raj_vnet, module.resource_group]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets_map
}

module "virtual_machine" {
  depends_on = [module.subnets, module.resource_group]
  source     = "../../modules/virtual_machine"
  vms        = var.vms
}