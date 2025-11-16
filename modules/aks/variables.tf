variable "RESOURCE_GROUP_NAME" {
    description = "Name of the resource group to create/use for AKS and ACR."
    type        = string
}

variable "LOCATION" {
    description = "Azure region where resources will be created."
    type        = string
}

variable "AKS_NAME" {
    description = "Name of the AKS cluster."
    type        = string
}

variable "DNS_PREFIX" {
    description = "DNS prefix for the AKS cluster."
    type        = string
}

variable "NODE_COUNT" {
    description = "Number of nodes in the default node pool."
    type        = number
    default     = 1
}

variable "VM_SIZE" {
    description = "VM size for nodes in the default node pool."
    type        = string
    default     = "Standard_DS2_v2"
}

variable "ACR_ID" {
  type = string
  description = "ACR Resource ID for AKS AcrPull role assignment"
}


variable "tags" {
    description = "Tags to apply to resources."
    type        = map(string)
    default     = {}
}