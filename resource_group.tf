resource "azurerm_resource_group" "rg_main" {
  name     = var.rg_name
  location = var.rg_region
  tags     = var.rg_tags
}