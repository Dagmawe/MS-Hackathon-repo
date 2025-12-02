#project creation
project_factory = [
  {
    project_id          = "host-np-project1"
    name                = "host-np-project1"
    billing_account     = "014CD6-C5F571-D1FFA4"
    folder_id           = "folders/663111463644"
    auto_create_network = false
    labels = {
      environment = "non-prod"
    }
    enable_shared_vpc_host_project = true
  },
  {
    project_id          = "red-np-project1"
    name                = "red-np-project1"
    billing_account     = "014CD6-C5F571-D1FFA4"
    folder_id           = "folders/889725146537"
    auto_create_network = false
    labels = {
      environment = "non-prod"
    }
    enable_shared_vpc_host_project = false
  },
  {
    project_id          = "internal-np-project1"
    name                = "internal-np-project1"
    billing_account     = "014CD6-C5F571-D1FFA4"
    folder_id           = "folders/120125875258"
    auto_create_network = false
    labels = {
      environment = "non-prod"
    }
    enable_shared_vpc_host_project = false
  },
  {
    project_id          = "internal-np-project2"
    name                = "internal-np-project2"
    billing_account     = "014CD6-C5F571-D1FFA4"
    folder_id           = "folders/120125875258"
    auto_create_network = false
    labels = {
      environment = "non-prod"
    }
    enable_shared_vpc_host_project = false
  },
  {
    project_id          = "internal-np-project3"
    name                = "internal-np-project3"
    billing_account     = "014CD6-C5F571-D1FFA4"
    folder_id           = "folders/120125875258"
    auto_create_network = false
    labels = {
      environment = "non-prod"
    }
    enable_shared_vpc_host_project = false
  }
]


# This file is used to define variables for the non-production environment in Terraform.
networks = [
  {
    project_id                   = "host-np-project1"
    network_name                 = "host-network"
    routing_mode                 = "GLOBAL"
    auto_create_subnetworks      = false
    bgp_best_path_selection_mode = "LEGACY"
    bgp_always_compare_med       = true
    bgp_inter_region_cost        = "ADD_COST_TO_MED"
  },
  {
    project_id                   = "red-np-project1"
    network_name                 = "red-network"
    routing_mode                 = "GLOBAL"
    auto_create_subnetworks      = false
    bgp_best_path_selection_mode = "LEGACY"
    bgp_always_compare_med       = true
    bgp_inter_region_cost        = "ADD_COST_TO_MED"
  },
  {
    project_id                   = "internal-np-project1"
    network_name                 = "internal-network1"
    routing_mode                 = "GLOBAL"
    auto_create_subnetworks      = false
    bgp_best_path_selection_mode = "LEGACY"
    bgp_always_compare_med       = true
    bgp_inter_region_cost        = "ADD_COST_TO_MED"
  },
  {
    project_id                   = "internal-np-project1"
    network_name                 = "internal-network2"
    routing_mode                 = "GLOBAL"
    auto_create_subnetworks      = false
    bgp_best_path_selection_mode = "LEGACY"
    bgp_always_compare_med       = true
    bgp_inter_region_cost        = "ADD_COST_TO_MED"
  }

]


subnets = [
  {
    project_id   = "host-np-project1"
    network_name = "host-network"
    subnet = [
      {
        subnet_name   = "host-subnet-1"
        subnet_ip     = "10.0.0.0/20"
        subnet_region = "us-central1"
      },
      {
        subnet_name   = "host-nat-subnet"
        subnet_ip     = "10.2.0.0/20"
        subnet_region = "us-central1"
        purpose       = "PRIVATE_NAT"
      }
    ]
  },
  {
    project_id   = "red-np-project1"
    network_name = "red-network"
    subnet = [
      {
        subnet_name   = "red-subnet-1"
        subnet_ip     = "10.0.0.0/20"
        subnet_region = "us-east4"
      }
    ]
  },
  {
    project_id   = "internal-np-project1"
    network_name = "internal-network1"
    subnet = [
      {
        subnet_name   = "internal-subnet-1"
        subnet_ip     = "10.0.0.0/20"
        subnet_region = "us-east4"
      },
      {
        subnet_name   = "internal-subnet-1"
        subnet_ip     = "10.10.10.0/24"
        subnet_region = "us-central1"
      },
      {
        subnet_name   = "internal-subnet-1"
        subnet_ip     = "10.1.0.0/16"
        subnet_region = "us-east1"
      }
    ]
  },
  {
    project_id   = "internal-np-project1"
    network_name = "internal-network2"
    subnet = [
      {
        subnet_name   = "internal-subnet-2"
        subnet_ip     = "10.5.0.0/20"
        subnet_region = "us-east4"
      }
    ]
  }
]


# # hub and spoke configuration for NCC
ncc_hub_spoke = [
  {
    project_id   = "host-np-project1"
    ncc_hub_name = "ncc_hub-nonprod"
    trusted_projects = [
      #"red-np-project1"
    ]
    vpc_spokes = {
      "internal-spoke" = {
        uri                   = "projects/internal-np-project1/global/networks/internal-network1"
        include_export_ranges = ["10.0.0.0/15"] # 10.0.0.0/8
      },
      "host-spoke" = {
        uri                   = "projects/host-np-project1/global/networks/host-network"
        include_export_ranges = []
      }
      # "test-red-spoke" = {
      #   uri                   = "projects/red-np-project1/global/networks/red-network"
      #   exclude_export_ranges = []
      # }
    }
  }

]

# # dns zone and records 
# dns_zones = {
#   "private-zone-test" = {
#     type        = "private"
#     project_id  = "host-non-prod-project1"
#     domain      = "test.internal."
#     description = "Private DNS zone for non-prod"
#     private_visibility_config_networks = [
#       "projects/red-nonprod-xyz/global/networks/red-network"
#     ]
#     recordsets = [
#       {
#         name    = "app1"
#         type    = "A"
#         ttl     = 300
#         records = ["74.125.131.104"]
#       }
#     ]
#   }
#   # "peering-zone-test" = {
#   #   type        = "peering"
#   #   project_id  = "host-non-prod-project1"
#   #   domain      = "test.internal."
#   #   description = "Private DNS zone for non-prod"
#   #   private_visibility_config_networks = [
#   #     "projects/red-nonprod-xyz/global/networks/red-network"
#   #   ]
#   #   recordsets = [
#   #     {
#   #       name    = "app1"
#   #       type    = "A"
#   #       ttl     = 300
#   #       records = ["74.125.131.104"]
#   #     }
#   #   ]
#   # }
# }


router = [
  {
    project_id = "host-np-project1"
    name       = "host-cloud-router"
    network    = "host-network"
    region     = "us-central1"
  }
]
