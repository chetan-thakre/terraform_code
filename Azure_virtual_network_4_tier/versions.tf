# Terraform block 
terraform {
  required_version = ">=1.0.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=2.0"
    }

    random = {
      source  = "hashicorp/random"
      version = ">=2.0.0"
    }
  }
}


# provider block 

provider "azurerm" {
  features {
    
  }
  subscription_id = "3733fcc3-3fc1-4c36-a498-329bdc572645"
  tenant_id = "3a213908-b614-4980-9aca-038aebc16c43"
}