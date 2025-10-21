terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "=4.1.0"
        }
    }
}

provider "azurerm" {
  # make this step comment/remove before running the code, because it won't try to connect Azure
  resource_provider_registrations = "none" 
  features {}
    # add your authentication details to deploy in Azure
    #subscription_id = "XXXX-XXXX-XXXX-XXXX"
    #client_id = "XXXX-XXXX-XXXX-XXXX"
    #client_secret = "XXXX-XXXX-XXXX-XXXX"
    #tenant_id = "XXXX-XXXX-XXXX-XXXX"
}

resource "azurerm_resource_group" "rg1" {
    name = "${var.rgname}"
    location = "${var.rglocation}"
}


resource "azurerm_virtual_network" "vnet1" {
  name                = "${var.prefix}-network"
  address_space       = ["10.0.0.0/16"]
  resource_group_name = azurerm_resource_group.rg1.name
  #we can also mention ${var.rgname}, but every time it will check in var file.
  location            = azurerm_resource_group.rg1.location
}

resource "azurerm_subnet" "subnet1" {
  name                 = "${var.prefix}-subnet"
  resource_group_name  = azurerm_resource_group.rg1.name
  virtual_network_name = azurerm_virtual_network.vnet1.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_network_interface" "nic1" {
  name                = "${var.prefix}-nic"
  location            = azurerm_resource_group.rg1.location
  resource_group_name = azurerm_resource_group.rg1.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.subnet1.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_windows_virtual_machine" "vm1" {
  name                = "${var.prefix}-vm"
  resource_group_name = azurerm_resource_group.rg1.name
  location            = azurerm_resource_group.rg1.location
  size                = "Standard_F2"
  admin_username      = "adminuser"
  admin_password      = "admin#123" #you can provide your own password
  network_interface_ids = [
    azurerm_network_interface.nic1.id,
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2016-Datacenter"
    version   = "latest"
  }
}