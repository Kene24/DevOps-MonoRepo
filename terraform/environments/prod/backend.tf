terraform {
  backend "azurerm" {
    resource_group_name  = "rg-devsecops-core"
    storage_account_name = "devsecopstfstatent114"
    container_name       = "tfstate"
    key                  = "prod.terraform.tfstate" 
  }
}