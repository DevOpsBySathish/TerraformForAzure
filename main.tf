resource "azurerm_resource_group" "rg" {
  name     = var.RESOURCE_GROUP_NAME
  location = var.LOCATION
}

module "acr" {
  source              = "./modules/acr"
  ACR_NAME            = var.ACR_NAME
  RESOURCE_GROUP_NAME = azurerm_resource_group.rg.name
  LOCATION            = var.LOCATION
  SKU                 = var.SKU
  ADMIN_ENABLED       = var.ADMIN_ENABLED
}


module "aks" {
  source              = "./modules/aks"
  AKS_NAME            = var.AKS_NAME
  RESOURCE_GROUP_NAME = azurerm_resource_group.rg.name
  LOCATION            = var.LOCATION
  DNS_PREFIX          = var.DNS_PREFIX

  NODE_COUNT = var.NODE_COUNT
  VM_SIZE    = var.VM_SIZE

  ACR_ID = module.acr.id
}
