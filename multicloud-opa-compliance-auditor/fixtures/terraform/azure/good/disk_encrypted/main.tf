terraform {
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = ">= 3.0" }
  }
}
provider "azurerm" { features {} }

resource "azurerm_managed_disk" "good" {
  name                 = "disk-good"
  location             = "eastus"
  resource_group_name  = "rg"
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 32

  encryption_settings {
    enabled = true
  }

  tags = {
    require_cmek = "false"
  }
}
