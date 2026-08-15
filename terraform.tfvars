rg_name   = "SRD-18-1192-RG"
rg_region = "West Europe"
rg_tags = {
  "Environment" = "Dev"
  "Department"  = "IT"
}
vnets = {
  vnet01 = {
    name               = "SRD-18-1192-VNET"
    vnet_address_space = ["192.168.0.0/22"]
  }
}

subnets = {
  subnet_01 = {
    name           = "SRD-18-1192-SUBNET-01"
    address_prefix = ["192.168.0.0/26"]
  }
  subnet_02 = {
    name           = "SRD-18-1192-SUBNET-02"
    address_prefix = ["192.168.0.64/26"]
  }
  subnet_03 = {
    name           = "SRD-18-1192-Bastion-Subnet"
    address_prefix = ["192.168.1.0/26"]
  }
}

nics = {
  dev_vm_01 = {
    name = "SRD-18-1192-NIC-01"
  }
}

vms = {
  dev_vm_01 = {
    name            = "SRD-18-1192-VM-01"
    vm_size         = "Standard_B2ats_v2"
    image_publisher = "Canonical"
    image_offer     = "UbuntuServer"
    image_sku       = "24.04 LTS"
    image_version   = "latest"
    VM_architecture = "x64"
    admin_username  = "neo"
    admin_password  = "Ne0adm1n"
    osdisk_name     = "SRD-18-1192-VM-01-OSDISK"
    nic_name        = "SRD-18-1192-NIC-01"
    nic_subnet_name = "SRD-18-1192-SUBNET-01"
    nic_private_ip  = "pip_VM1"
    # availability_set_name = "SRD-18-1192-AVSET"
    # availability_options = "NoInfrastructureRedundancyRequired"
    # Zone_options
    # Security_type
    Availability_zone = "1"
}
}