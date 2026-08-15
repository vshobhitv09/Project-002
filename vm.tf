resource "azurerm_virtual_machine" "dev_vms" {
  for_each            = var.vms
  name                = each.value.name
  location            = var.rg_region
  resource_group_name = azurerm_resource_group.rg_01.name
  network_interface_ids = [
    azurerm_network_interface.nics[each.key].id,
  ]
  vm_size = each.value.vm_size

  storage_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = "latest"
  }

  storage_os_disk {
    name              = each.value.name
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

  os_profile {
    computer_name  = each.value.name
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
  }

  os_profile_linux_config {
    disable_password_authentication = false
  }
}