# # create router and nat resources
module "router" {
  source = "../modules/router"

  for_each = { for router in var.router : router.project_id => router }
  name     = each.value.name
  network  = each.value.network
  project  = each.value.project_id
  region   = each.value.region
  #bgp      = each.value.bgp
}

# module "nat" {
#   source        = "../../MS_Share_Repo/modules/nat"
#   project_id    = "my-project-id"
#   router_name   = "my-cloud-router"
#   router_region = "us-east1"

#   nats = [
#     {
#       name = "nat-gateway-1"

#       # NAT IP config
#       nat_ip_allocate_option = "MANUAL_ONLY"
#       nat_ips = [
#         "projects/my-project-id/regions/us-east1/addresses/nat-ip-1"
#       ]

#       # Logging
#       log_config = {
#         enable = true
#         filter = "ALL"
#       }

#       # Subnetwork mappings
#       subnetworks = [
#         {
#           name                     = "projects/my-project-id/regions/us-east1/subnetworks/private-subnet-1"
#           source_ip_ranges_to_nat  = ["ALL_IP_RANGES"]
#           secondary_ip_range_names = []
#         }
#       ]

#       # NAT rules (CEL expressions)
#       rules = [
#         {
#           rule_number = 1000
#           match       = "ipInRange(srcIp, '10.10.1.0/24')"
#           description = "NAT rule for subnet 10.10.1.0/24"
#           action = {
#             source_nat_active_ips    = ["projects/my-project-id/regions/us-east1/addresses/nat-ip-1"]
#             source_nat_drain_ips     = []
#             source_nat_active_ranges = null
#             source_nat_drain_ranges  = null
#           }
#         },
#         {
#           rule_number = 2000
#           match       = "ipInRange(srcIp, '10.10.2.0/24') && ipProtocol == 'TCP'"
#           description = "NAT rule for TCP traffic from 10.10.2.0/24"
#           action = {
#             source_nat_active_ips    = ["projects/my-project-id/regions/us-east1/addresses/nat-ip-1"]
#             source_nat_drain_ips     = []
#             source_nat_active_ranges = null
#             source_nat_drain_ranges  = null
#           }
#         }
#       ]
#     }
#   ]
# }

