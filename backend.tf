terraform {
  backend "azurerm" {
    resource_group_name  = "resourcegroupnamehere" 
    storage_account_name = "storageaccountnamehere"
    container_name       = "containernamehere"
    #key                  = "statefilenamehere" # e.g. "prod-terraform.tfstate"
  }
}