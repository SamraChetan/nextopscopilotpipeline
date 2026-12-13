subscription_id = "2f351a8d-ec65-4b33-a508-972f9597235e"

resource_groups = {
  qa = {
    name     = "rg-nextops-qa"
    location = "westus"
  }
}

virtual_networks = {
  qa = {
    name                = "vnet-nextops-qa"
    location            = "westus"
    resource_group_name = "rg-nextops-qa"
    address_space       = ["10.1.0.0/16"]
  }
}

subnets = {
  qa = {
    name                 = "snet-nextops-qa"
    resource_group_name  = "rg-nextops-qa"
    virtual_network_name = "vnet-nextops-qa"
    address_prefixes     = ["10.1.1.0/24"]
  }
}

virtual_machines = {
  qa = {
    name                 = "vm-nextops-qa-01"
    location             = "westus"
    resource_group_name  = "rg-nextops-qa"
    virtual_network_name = "vnet-nextops-qa"
    subnet_name          = "snet-nextops-qa"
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
