resource "azurerm_storage_account" "storage" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  # dynamic "identity" {
  #   for_each = var.enable_managed_identity ? [1] : []
  #   content {
  #     type         = "UserAssigned"
  #     identity_ids = var.identity_ids
  #   }
  # }
}