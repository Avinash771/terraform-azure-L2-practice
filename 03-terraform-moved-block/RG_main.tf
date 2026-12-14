terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=5.0.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
  subscription_id = "b991e8c1-e481-46e8-94e8-809658fc9f71"
}

# Create a resource group
resource "azurerm_resource_group" "rg_final" {
  name     = "Cloudy-resources"
  location = "West Europe"
}

moved {
  from = azurerm_resource_group.rg_new
  to   = azurerm_resource_group.rg_final
}

