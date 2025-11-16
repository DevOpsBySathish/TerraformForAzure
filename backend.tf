terraform {
  backend "azurerm" {
    resource_group_name  = "resourcegroup-terraform-backend"
    storage_account_name = "terraformsabackendct"
    container_name       = "tfstate-container"
    key                  = "Lbcl4podg+qSnEqf3q3Z+L08NMMQQwxZQnpudNDx26B5kL4Qd7IU0K3ernNyGGHLz0p3e3cGzfXQ+AStRH6Rqg=="
  }
}