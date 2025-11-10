module "nonidentity_storage" {
  source = "../../modules/storageacc"

  storage_account_name     = "stgnonidentity${var.environment}"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"


}