variable "rgs" {}
variable "storage_account" {}

module "storage_account" {
  source = "../../modules/azurerm_storage_account"
  storage_account = var.storage_account
}


module "resource_group" {
  source = "../../modules/azurerm_resource_group"
  resource_group = var.rgs
  }
  

