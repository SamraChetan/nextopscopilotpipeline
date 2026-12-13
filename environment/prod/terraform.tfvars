subscription_id = "2f351a8d-ec65-4b33-a508-972f9597235e"

resource_groups = {
  prod = {
    name     = "rg-nextops-prod"
    location = "westus"
  }
}

virtual_networks = {
  prod = {
    name                = "vnet-nextops-prod"
    location            = "westus"
    resource_group_name = "rg-nextops-prod"
    address_space       = ["10.2.0.0/16"]
  }
}

subnets = {
  prod = {
    name                 = "snet-nextops-prod"
    resource_group_name  = "rg-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    address_prefixes     = ["10.2.1.0/24"]
  }
}

virtual_machines = {
  prod = {
    name                 = "vm-nextops-prod-01"
    location             = "westus"
    resource_group_name  = "rg-nextops-prod"
    virtual_network_name = "vnet-nextops-prod"
    subnet_name          = "snet-nextops-prod"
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
