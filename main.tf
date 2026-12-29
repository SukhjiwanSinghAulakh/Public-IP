resource "azurerm_public_ip" "pip" {
  for_each = var.public_ips

  name                = "${lower(var.environment)}-pip-${each.value.name}"
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  location            = data.azurerm_resource_group.rg[each.key].location

  allocation_method = each.value.allocation_method
  sku               = each.value.sku

  zones                   = each.value.zones
  ip_version              = each.value.ip_version
  domain_name_label       = each.value.domain_name_label
  idle_timeout_in_minutes = each.value.idle_timeout_in_minutes

  tags = each.value.tags
}