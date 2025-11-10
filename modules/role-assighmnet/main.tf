# resource "azurerm_role_assignment" "storage_blob_data_reader_assignment" {
#   scope                = var.scope
#   role_definition_name = var.role_definition_name
#   principal_id         = var.principal_id
# }



resource "azurerm_role_assignment" "storage_role_assignment" {
  for_each = {for rbac in var.rbac_policies : "${rbac.display_name}:${rbac.role}" => rbac}
  scope                = each.value.scope
  role_definition_name = each.value.role
  principal_id         = each.value.object_id
}

output "assighmnet_ids" {

  value = values(azurerm_role_assignment.storage_role_assignment)[*].id
  
}