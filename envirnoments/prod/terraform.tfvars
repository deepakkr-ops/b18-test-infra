rgs = {
  rg1 = {
    name     = "rgs-prod"
    location = "centralindia"
  }
}

storage_account = {
  sa1 = {
    name                     = "stprod1100"
    resource_group_name      = "rgs-prod"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "GRS"
  }
}
