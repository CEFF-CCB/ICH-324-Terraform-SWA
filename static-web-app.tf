data "azurerm_resource_group" "resource-group" {
  name = "rg-ich-324-${var.cp-username}"
}



resource "azurerm_static_web_app" "staticwebapp" {
  name = "app-${var.cp-username}"
  location = "east us 2"
  resource_group_name = data.azurerm_resource_group.resource-group.name
  sku_tier = "Free"
}