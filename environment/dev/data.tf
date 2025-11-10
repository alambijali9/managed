data "azurerm_user_assigned_identity" "existing_identity" {
  name                = "testing"
  resource_group_name = "test"
}