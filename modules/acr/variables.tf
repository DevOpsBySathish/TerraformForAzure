variable "acr_name" {
    type = string
    description = "Name of the ACR"
}

variable "resource_group_name" {
    type = string
    description = "Name of the resource group"
}

variable "location" {
    type = string
    description = "Name of the Location"
}

variable "sku" {
    type = string
    default = "Standard"
}

variable "admin_enabled" {
    type = bool
    default = false
}