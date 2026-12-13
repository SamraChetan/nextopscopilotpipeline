variable "virtual_machines" {
  description = "A map of Linux virtual machines to create."
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    virtual_network_name = string
    subnet_name          = string
    size                 = string
    admin_username       = string
    admin_password       = string
    ssh_source_cidr      = string
    storage_account_type = string
    image_publisher      = string
    image_offer          = string
    image_sku            = string
    image_version        = string
  }))
}