resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "acr" {
  source              = "./modules/acr"
  acr_name            = var.acr_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  sku                 = var.sku
  admin_enabled       = var.admin_enabled
}


module "aks" {
  source              = "./modules/aks"
  aks_name            = var.aks_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  dns_prefix          = var.dns_prefix

  node_count = var.node_count
  vm_size    = var.vm_size

  acr_id = module.acr.id
}
