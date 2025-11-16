resource "azurerm_kubernetes_cluster" "aks" {
    name                = var.AKS_NAME
    location            = var.LOCATION
    resource_group_name = var.RESOURCE_GROUP_NAME
    dns_prefix          = var.DNS_PREFIX

    default_node_pool {
        name       = "default"
        node_count = var.NODE_COUNT
        vm_size    = var.VM_SIZE
    }

    identity {
        type = "SystemAssigned"
    }
}

resource "azurerm_role_assignment" "aks_acr" {
    scope              = var.ACR_ID
    role_definition_name = "AcrPull"
    principal_id       = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
}