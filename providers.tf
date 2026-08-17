terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
      # version = "~> 3.0"
    }
  }
}
provider "azurerm" {
  features {}
}