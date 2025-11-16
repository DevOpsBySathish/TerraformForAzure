output "acr_login_server" {
  value = module.acr.login_server
}

output "acr_id" {
  value = module.acr.id
}

output "aks_name" {
  description = "The AKS cluster name"
  value       = module.aks.aks_name
}

output "aks_id" {
  description = "The AKS cluster ID"
  value       = module.aks.aks_id
}

output "aks_kubelet_identity" {
  description = "The kubelet identity of the AKS cluster"
  value       = module.aks.kubelet_identity
}

# Kubeconfig
output "kube_config" {
  description = "The kubeconfig for the AKS cluster"
  value       = module.aks.kube_config
  sensitive   = true
}

# AKS API Server
output "aks_host" {
  description = "The AKS Kubernetes API server URL"
  value       = module.aks.aks_host
  sensitive   = true
}