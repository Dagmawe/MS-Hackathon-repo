resource "google_compute_router_nat" "nats" {
  name                               = "host-nat-gateway"
  project                            = "host-np-project1"
  router                             = module.router["host-np-project1"].router.name
  region                             = module.router["host-np-project1"].router.region
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS" # must be ALL_SUBNETWORKS_ALL_IP_RANGES or LIST_OF_SUBNETWORKS for PRIVATE NAT per API rules
  type                               = "PRIVATE"
  nat_ip_allocate_option             = null # Not applicable for PRIVATE NAT only Public NAT
  nat_ips                            = null # Not applicable for PRIVATE NAT only Public NAT

  subnetwork {
    name                    = "projects/host-np-project1/regions/us-central1/subnetworks/host-nat-subnet"
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"] # needs to ALL_IP_RANGES for private NAT per API rules
  }

  rules {
    rule_number = 100
    description = "NAT rule for subnet host-nat-subnet"
    match       = "nexthop.hub == '//networkconnectivity.googleapis.com/projects/host-np-project1/locations/global/hubs/ncc_hub-nonprod'"
    action {
      source_nat_active_ranges = ["projects/host-np-project1/regions/us-central1/subnetworks/host-nat-subnet"]
    }
  }
}



resource "google_compute_route" "custom_route" {
  project          = "host-np-project1"
  name             = "custom-route-to-internet"
  network          = "projects/host-np-project1/global/networks/host-network"
  dest_range       = "199.36.153.8/30"
  priority         = 1000
  next_hop_gateway = "default-internet-gateway" # ✅ Use this for Internet
}


output "router" {
  value = module.router["host-np-project1"].router.name

}

output "region" {
  value = module.router["host-np-project1"].router.region
}
