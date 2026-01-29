terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "=4.0.0"
    }
  }
}


provider "azurerm" {
  #resource_provider_registrations = "none" # This is only required when the User, Service Principal, or Identity running Terraform lacks the permissions to register Azure Resource Providers.
  features {}
client_id = "55f5a120-b536-40aa-b9b1-88bb8a101048"
tenant_id = "518b32b2-b122-43e7-a766-960beb7499f3"
client_secret = "D2A8Q~tCnTiQytGEyg6jPgXIgwgoXeiFh1Cntbge"
subscription_id = "9f1d9528-b481-43e9-9ac6-aa5ee102f2ff"
}

module "dev_networking" {
  source = "../../modules/networking"
  rg_name                = "rg-dev"
  location                = "Central India" 
  vnet_name               = "vnet-dev"
  vnet_address_space      = ["10.0.0.0/16"]
  subnet_name             = "snet-dev-01"
  subnet_address_prefixes = ["10.0.1.0/24"]
}


