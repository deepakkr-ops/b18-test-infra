rgs = {
  rg1 = {
    name     = "rgs-preprod"
    location = "centralindia"
  }
}

storage_account = {
  sa1 = {
    name                     = "stpreprod1100"
    resource_group_name      = "rgs-preprod"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}


