resource "azurerm_container_registry" "acrdemo" {
    name = var.ACR_NAME
    resource_group_name = var.RESOURCE_GROUP_NAME
    location = var.LOCATION
    sku = var.SKU
    admin_enabled = var.ADMIN_ENABLED

    tags = {
        envirnoment = "Development"
        managed_by = "Terrform"
    }
}