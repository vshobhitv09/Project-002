# Creating Azure Virtual Network
resource "azurerm_virtual_network" "vnet_01" {
  # depends_on          = [azurerm_resource_group.rg_01]
  for_each            = var.vnets
  name                = each.value.name
  address_space       = each.value.vnet_address_space
  location            = var.rg_region
  resource_group_name = azurerm_resource_group.rg_01.name
}

resource "azurerm_subnet" "subnets" {
  for_each             = var.subnets
  name                 = each.value.name
  resource_group_name  = azurerm_resource_group.rg_01.name
  virtual_network_name = azurerm_virtual_network.vnet_01["vnet01"].name
  address_prefixes     = each.value.address_prefix
}

resource "azurerm_network_interface" "nics" {
  for_each            = var.nics
  name                = each.value.name
  location            = var.rg_region
  resource_group_name = azurerm_resource_group.rg_01.name

  ip_configuration {
    name                          = "${each.value.name}-ipconfig"
    subnet_id                     = azurerm_subnet.subnets["subnet_01"].id
    private_ip_address_allocation = "Dynamic"
  }
}