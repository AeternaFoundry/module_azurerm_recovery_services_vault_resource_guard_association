resource "azurerm_recovery_services_vault_resource_guard_association" "recovery_services_vault_resource_guard_associations" {
  for_each = var.recovery_services_vault_resource_guard_associations

  resource_guard_id = each.value.resource_guard_id
  vault_id          = each.value.vault_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

