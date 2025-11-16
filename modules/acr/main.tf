resource "azurerm_container_registry" "acrdemo" {
    name = var.acr_name
    resource_group_name = var.resource_group_name
    location = var.location
    sku = var.sku
    admin_enabled = var.admin_enabled

    tags = {
        envirnoment = "Development"
        managed_by = "Terrform"
    }
}