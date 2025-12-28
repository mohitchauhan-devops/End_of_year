dev_rg_name = {
  "rg1" = {
    rg_name = "rg-dev-app1"
    location = "central india"
    tags = {
        environment = "dev"
        onwer = "team1"
    }
  }
  # "rg2" = {
  #   rg_name = "rg-dev-app2"
  #   location = "central india"
  #   tags = {
  #       environment = "dev"
  #       onwer = "team2"
  #   }
  # }
}

dev_networking = {
  "vnet" = {
    vnet_name = "car-vnet"
    # rg_name = "rg-dev-app1"
    # rg_name = module.rg["rg1"].resource_group.name
    location = "central india"
    address_space = ["10.0.0.0/24"]
    
    subnets = {
      sn1 = {
        name = "frontend-subnet"
        address_prefixes = ["10.0.0.0/29"]
      }
      sn2 = {
        name = "backendend-subnet"
        address_prefixes = ["10.0.0.8/29"]
      }
    }
  }
}

dev_nsg = {
  frontend = {
    nsg_name    = "frontend-nsg"
    location    = "central india"
    subnet_name = "frontend-subnet"
  }

  backend = {
    nsg_name    = "backend-nsg"
    location    = "central india"
    subnet_name = "backendend-subnet"
  }
}

dev_pip = {
  frontend = {
    pip_name = "frontend-pip"
    location = "central india"
  }
  backend = {
    pip_name = "backend-pip"
    location = "central india"
  }
}

dev_vm = {
  frontend = {
    nic_name       = "frontend-nic"
    vm_name        = "frontend-vm"
    vm_size        = "Standard_D2s_v3"
    location       = "central india"
    subnet_name    = "frontend-subnet"
    admin_username = "azureuser"
    admin_password = "Password@12345"
  }

  backend = {
    nic_name       = "backend-nic"
    vm_name        = "backend-vm"
    vm_size        = "Standard_D2s_v3"
    location       = "central india"
    subnet_name    = "backendend-subnet"
    admin_username = "azureuser"
    admin_password = "Password@12345"
  }
}
