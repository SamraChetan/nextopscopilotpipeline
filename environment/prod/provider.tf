terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }

  backend "azurerm" {
    resource_group_name  = "kelarg00"
    storage_account_name = "kelastorage00"
    container_name       = "prod-tfstate"
    key                  = "terraform.tfstate"
    subscription_id      = "2f351a8d-ec65-4b33-a508-972f9597235e"
    use_azuread_auth     = true
    use_cli              = true
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}
