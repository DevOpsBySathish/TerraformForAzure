output "aks_id" {
    value       = azurerm_kubernetes_cluster.aks.id
    description = "The Kubernetes cluster ID"
}

output "aks_name" {
    value       = azurerm_kubernetes_cluster.aks.name
    description = "The Kubernetes cluster name"
}

output "kubelet_identity" {
  value = azurerm_kubernetes_cluster.aks.kubelet_identity[0].object_id
}

output "kube_config" {
    value       = azurerm_kubernetes_cluster.aks.kube_config_raw
    sensitive   = true
    description = "Raw Kubernetes config"
}

output "aks_host" {
    value       = azurerm_kubernetes_cluster.aks.kube_config[0].host
}