terraform {
  backend "azurerm" {
    resource_group_name  = "resourcegroupnamehere" 
    storage_account_name = "storageaccountnamehere"
    container_name       = "containernamehere"
    #here you can specify the key for the state file
  }
}