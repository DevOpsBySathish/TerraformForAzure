variable "ACR_NAME" {
  type        = string
  description = "Name of the ACR"
}

variable "RESOURCE_GROUP_NAME" {
  type        = string
  description = "Resource Group Name"
}

variable "LOCATION" {
  type        = string
  description = "Location of the resource"
}

variable "SKU" {
  type    = string
  default = "Standard"
}

variable "ADMIN_ENABLED" {
  type    = bool
  default = false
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

variable "SUBSCRIPTION_ID" {
  type = string
}

variable "CLIENT_ID" {
  type = string
}

variable "CLIENT_SECRET" {
  type      = string
  sensitive = true
}

variable "TENANT_ID" {
  type = string
}