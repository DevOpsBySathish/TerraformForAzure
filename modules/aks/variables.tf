variable "resource_group_name" {
    description = "Name of the resource group to create/use for AKS and ACR."
    type        = string
}

variable "location" {
    description = "Azure region where resources will be created."
    type        = string
}

variable "aks_name" {
    description = "Name of the AKS cluster."
    type        = string
}

variable "dns_prefix" {
    description = "DNS prefix for the AKS cluster."
    type        = string
}

variable "node_count" {
    description = "Number of nodes in the default node pool."
    type        = number
    default     = 1
}

variable "vm_size" {
    description = "VM size for nodes in the default node pool."
    type        = string
    default     = "Standard_DS2_v2"
}

variable "acr_id" {
  type = string
  description = "ACR Resource ID for AKS AcrPull role assignment"
}


variable "tags" {
    description = "Tags to apply to resources."
    type        = map(string)
    default     = {}
}