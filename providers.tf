# We strongly recommend using the required_providers block to set the
# Azure Provider source and version being used
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.1.0"
    }
    azapi = {
      source  = "Azure/azapi"
      version = "~> 2.4"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}

  #client_id       = "xxxxxxxxxxx" <-- this is Azure Service Principal appID 
  #client_secret   = "xxxxxxxxxxx" <-- this is Azure Service Principal password 
  #tenant_id       = "xxxxxxxxxxx" <-- this is the Tenant ID
  #subscription_id = "xxxxxxxxxxx" <-- this is your subscription id
}

## populate these environment variable
# $Env:ARM_CLIENT_ID = "<APPID_VALUE>"
# $Env:ARM_CLIENT_SECRET = "<PASSWORD_VALUE>"
# $Env:ARM_SUBSCRIPTION_ID = "<SUBSCRIPTION_ID>"
# $Env:ARM_TENANT_ID = "<TENANT_VALUE>"
