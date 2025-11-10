module "redis_storage" {
  source = "../../modules/storageacc"

  storage_account_name     = "stredis${var.environment}"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  # enable_managed_identity  = true
  # identity_ids             = [data.azurerm_user_assigned_identity.existing_identity.id]

}

module "configpromo_storage" {
  source = "../../modules/storageacc"

  storage_account_name     = "stconfigpromo${var.environment}"
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  # enable_managed_identity  = false

}
module "role_assignment" {
  source = "../../modules/role-assighmnet"

  rbac_policies = [
    {
      display_name = "RedisStorageAccountReader"
      role         = "Storage Blob Data contributor"
      scope        = module.redis_storage.storage_account_id
      object_id    = data.azurerm_user_assigned_identity.existing_identity.principal_id
    }
  ]



  # scope                = module.redis_storage.storage_account_id
  # role_definition_name = "Storage Account Contributor"
  # principal_id         = data.azurerm_user_assigned_identity.existing_identity.principal_id
}
