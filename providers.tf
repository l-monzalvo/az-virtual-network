terraform {
  required_version = ">=0.12"

  required_providers {
#    
#   Azure API plugin
#   allows Terraform to manage Azure resources even when they are not 
#   yet supported in the standard AzureRM provider. Additionally, it 
#   allows you to interact directly with Azure’s REST APIs.
#
    azapi = {
      source  = "azure/azapi"
      version = "~>1.5"
    }
#    
#    AzureRM (Azure Resource Manager) manages Microsoft Azure resources.
#
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
#      version = "4.57.0"
    }
#    
#   Azure Random plugin
#   Many cloud resources (DNS, storage accounts) require globally unique names.
#   the random provider helps avoid name conflicts.
#
    random = {
      source  = "hashicorp/random"
      version = "~>3.0"
    }
  }
}

provider "azurerm" {
  features {}
}
