terraform {
  backend "azurerm" {
    resource_group_name  = "resourcegroup-terraform-backend"
    storage_account_name = "terraformsabackendct"
    container_name       = "tfstate-container"
    key                  = "terraform.tfstate"
  }
}