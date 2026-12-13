subscription_id = "2f351a8d-ec65-4b33-a508-972f9597235e"

resource_groups = {
  dev = {
    name     = "rg-nextops-dev"
    location = "westus"
  }
}

virtual_networks = {
  dev = {
    name                = "vnet-nextops-dev"
    location            = "westus"
    resource_group_name = "rg-nextops-dev"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  dev = {
    name                 = "snet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

virtual_machines = {
  dev = {
    name                 = "vm-nextops-dev-01"
    location             = "westus"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    subnet_name          = "snet-nextops-dev"
    size                 = "Standard_B2s"
    admin_username       = "azureadmin"
    admin_password       = null
    ssh_source_cidr      = null
    storage_account_type = "Standard_LRS"
    image_publisher      = "Canonical"
    image_offer          = "0001-com-ubuntu-server-jammy"
    image_sku            = "22_04-lts-gen2"
    image_version        = "latest"
  }
}