variable "ACR_NAME" {
    type = string
    description = "Name of the ACR"
}

variable "RESOURCE_GROUP_NAME" {
    type = string
    description = "Name of the resource group"
}

variable "LOCATION" {
    type = string
    description = "Name of the Location"
}

variable "SKU" {
    type = string
    default = "Standard"
}

variable "ADMIN_ENABLED" {
    type = bool
    default = false
}