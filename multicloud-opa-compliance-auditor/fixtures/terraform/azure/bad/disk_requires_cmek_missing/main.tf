terraform {
  required_providers {
    azurerm = { source = "hashicorp/azurerm", version = ">= 3.0" }
  }
}
provider "azurerm" { features {} }

resource "azurerm_managed_disk" "bad_cmek" {
  name                 = "disk-bad-cmek"
  location             = "eastus"
  resource_group_name  = "rg"
  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 32

  tags = {
    require_cmek = "true"
  }

  # disk_encryption_set_id intentionally missing
}
