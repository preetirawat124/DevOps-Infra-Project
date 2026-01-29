resource_group = {
  rg1 = {
    rg_name    = "libra-rg"
    location   = "east us"
    managed_by = "rawat"
    # tags = {
    #   environment = "dev"
    #   project     = "terraform-setup"
    # }
  }

}

virtual_network = {
  vnet1 = {
    vnet_name     = "libra-vnet"
    rg_name       = "libra-rg"
    location      = "east us"
    address_space = ["10.0.0.0/16"]
    # dns_servers             = ["8.8.8.8", "8.8.4.4"]
    # flow_timeout_in_minutes = 10
    # tags = {
    #   environment = "dev"
    #   project     = "terraform-setup"
    #   owner       = "libra"
    # }
  }
}

subnet = {
  subnet1 = {
    subnet_name      = "libra-subne1"
    vnet_name        = "libra-vnet"
    rg_name          = "libra-rg"
    address_prefixes = ["10.0.0.0/24"]
    # service_endpoints = ["Microsoft.Storage"]
    # delegation = [
    #   {
    #     name = "delegation1"
    #     service_delegation = {
    #       name    = "Microsoft.Web/serverFarms"
    #       actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    #     }
    #   }
    # ]
  }

  subnet2 = {
    subnet_name                           = "libra-subnet2"
    vnet_name                             = "libra-vnet"
    rg_name                               = "libra-rg"
    address_prefixes                      = ["10.0.1.0/24"]
    private_endpoint_network_policies     = "Disabled"
    private_link_service_network_policies = "Enabled"
    # delegation = [
    #   {
    #     name = "delegation1"
    #     service_delegation = {
    #       name    = "Microsoft.Web/serverFarms"
    #       actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    #     }
    #   }
    # ]
  }

  subnet3 = {
    subnet_name                           = "librasubnet3"
    vnet_name                             = "libra-vnet"
    rg_name                               = "libra-rg"
    address_prefixes                      = ["10.0.2.0/24"]
    private_endpoint_network_policies     = "Disabled"
    private_link_service_network_policies = "Enabled"

  }
}

public_ip = {
  lbpip = {
    pip_name          = "libra-lb-pip"
    rg_name           = "libra-rg"
    location          = "east us"
    allocation_method = "Static"
    sku               = "Standard"
    domain_name_label = "libra-lb"
    # idle_timeout_in_minutes = 10
    # zones                   = ["1", "2", "3"]
    # tags = {
    #   environment = "dev"
    #   project     = "loadbalancer"
    # }
  }

  bastion_pip = {
    pip_name          = "libra-bastion-pip"
    rg_name           = "libra-rg"
    location          = "east us"
    allocation_method = "Static"
    sku               = "Standard"
    # domain_name_label = "libra-bastion"
  }
}


network_nic = {
  nic1 = {
    nic_name                      = "libranic1"
    location                      = "east us"
    rg_name                       = "libra-rg"
    ip_config_name                = "internal"
    private_ip_meth               = "Dynamic"
    subnet_name                   = "libra-subne1"
    vnet_name                     = "libra-vnet"
    enable_accelerated_networking = true
    tags = {
      environment = "dev"
      owner       = "libra"
    }
  }

  nic2 = {
    nic_name             = "libranic2"
    location             = "east us"
    rg_name              = "libra-rg"
    ip_config_name       = "internal"
    private_ip_meth      = "Dynamic"
    subnet_name          = "libra-subnet2"
    vnet_name            = "libra-vnet"
    enable_ip_forwarding = true
  }
}


virtual_machine = {
  vm1 = {
    vm_name        = "vm1"
    rg_name        = "libra-rg"
    location       = "east us"
    vm_size        = "Standard_DC1ds_v3"
    admin_username = "Useradmin"
    admin_password = "Useradmin@1234"
    nic_name       = "libranic1"
  }

  vm2 = {
    vm_name        = "vm2"
    rg_name        = "libra-rg"
    location       = "east us"
    vm_size        = "Standard_DC1ds_v3"
    admin_username = "Useradmin"
    admin_password = "Useradmin@1234"
    nic_name       = "libranic2"
  }
}

network_nsg = {
  nsg1 = {
    nsg_name = "web-nsg"
    location = "eastus"
    rg_name  = "libra-rg"

    rules = [
      {
        rule_name                  = "allow-http"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }

  nsg2 = {
    nsg_name = "db-nsg"
    location = "eastus"
    rg_name  = "libra-rg"

    rules = [
      {
        rule_name                  = "allow-sql"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "1433"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}


azure_bastion = {
  bastion1 = {
    bastion_name       = "libra-bastion"
    location           = "eastus"
    rg_name            = "libra-rg"
    vnet_name          = "libra-vnet"
    bastion_subnetname = "AzureBastionSubnet"
    address_prefixes   = ["10.0.3.0/27"]
    pip_name           = "libra-bastion-pip"
  }
}


application_gateways = {
  appgw1 = {
    name        = "example-appgateway"
    rg_name     = "libra-rg"
    location    = "eastus"
    subnet_name = "librasubnet3"
    vnet_name   = "libra-vnet"
    pip_name    = "libra-lb-pip"

    sku = {
      name     = "Standard_v2"
      tier     = "Standard_v2"
      capacity = 2
    }

    gateway_ip_configuration = {
      name = "my-gateway-ip-configuration"

    }

    frontend_ports = {
      http = {
        name = "frontend-port-80"
        port = 80
      }
    }

    frontend_ip_configurations = {
      public = {
        name = "frontend-ip"

      }
    }

    backend_address_pools = {
      pool1 = {
        name = "backend-pool"
      }
    }

    backend_http_settings = {
      http = {
        name                  = "http-setting"
        cookie_based_affinity = "Disabled"
        path                  = "/path1/"
        port                  = 80
        protocol              = "Http"
        request_timeout       = 60
      }
    }

    http_listeners = {
      listener1 = {
        name                           = "http-listener"
        frontend_ip_configuration_name = "frontend-ip"
        frontend_port_name             = "frontend-port-80"
        protocol                       = "Http"
      }
    }

    request_routing_rules = {
      rule1 = {
        name                       = "routing-rule"
        priority                   = 9
        rule_type                  = "Basic"
        http_listener_name         = "http-listener"
        backend_address_pool_name  = "backend-pool"
        backend_http_settings_name = "http-setting"
      }
    }
    vm_backend_association = {
      vm1 = {
        backend_pool_name     = "backend-pool"
        ip_configuration_name = "internal"
        nic_name              = "libranic1"
        rg_name               = "libra-rg"
      }

      vm2 = {
        backend_pool_name     = "backend-pool"
        ip_configuration_name = "internal"
        nic_name              = "libranic2"
        rg_name               = "libra-rg"
      }
    }
  }
}




# loadbalancer = {
#   lb1 = {
#     lb_name           = "TestLoadBalancer"
#     location          = "east us"
#     rg_name           = "libra-rg"
#     frontend_ip_name  = "frontendlbip"
#     backend_pool_name = "BackEndAddressPool"
#     lb_rule_name      = "newrule1"
#     protocol          = "Tcp"
#     frontend_port     = 80
#     backend_port      = 80
#     lb_prob_name      = "lbprob1"
#     lb_prob_port      = 80
#     pip_name          = "libra-lb-pip"
#   }
# }
