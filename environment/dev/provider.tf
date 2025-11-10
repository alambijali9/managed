terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.37.0"
    }
  }
}

# azurerm (default)

provider "azurerm" {
  features {}
  subscription_id = "d9c68593-c87a-42f2-bb12-5790e8c4b9b1"
}

