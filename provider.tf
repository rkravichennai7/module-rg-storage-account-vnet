provider "azurerm" {
  # Configuration options
  subscription_id = "381b371f-c06d-4487-a677-8d1e6f61613f"
  features {}
}
# Terraform Block hai jo Microsoft Azure cloud ka use kar raha hai
terraform { 
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.37.0"
    }
  }
}