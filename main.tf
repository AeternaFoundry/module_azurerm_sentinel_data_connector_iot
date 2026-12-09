resource "azurerm_sentinel_data_connector_iot" "sentinel_data_connector_iots" {
  for_each = var.sentinel_data_connector_iots

  log_analytics_workspace_id = each.value.log_analytics_workspace_id
  name                       = each.value.name
  subscription_id            = each.value.subscription_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

