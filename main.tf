resource "azurerm_api_management_gateway_certificate_authority" "api_management_gateway_certificate_authorities" {
  for_each = var.api_management_gateway_certificate_authorities

  api_management_id = each.value.api_management_id
  certificate_name  = each.value.certificate_name
  gateway_name      = each.value.gateway_name
  is_trusted        = each.value.is_trusted

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

