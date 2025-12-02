# terraform {
#   backend "gcs" {
#     bucket = "my-company-terraform-states-gcs"
#     prefix = "project-alpha"            
#   }
# }


# resource "google_compute_router" "router" {
#   project = "host-non-prod-project1"
#   name    = "nat-router"
#   network = module.non-prod-network["host-non-prod-project1"].network.id
#   region  = "us-central1"
# }
# resource "google_compute_address" "nat_ips" {
#   name    = "nat-static-ip"
#   region  = "us-central1"
#   project = "host-non-prod-project1"
# }

# resource "google_compute_router_nat" "nat" {
#   name   = "nat-manual"
#   router = google_compute_router.router.name
#   region = google_compute_router.router.region

#   nat_ip_allocate_option             = "MANUAL_ONLY"
#   type                               = "PRIVATE"
#   nat_ips                            = [google_compute_address.nat_ips.self_link]
#   source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
#   project                            = "host-non-prod-project1"
#   subnetwork {
#     name                    = "projects/red-nonprod-xyz/regions/us-central1/subnetworks/red-subnet-1"
#     source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
#   }
#   log_config {
#     enable = true
#     filter = "ERRORS_ONLY"
#   }
# }


# resource "google_network_connectivity_spoke" "vpc_spoke" {
#   project  = "internal-nonprod-xyz"
#   name     = "test-spoke"
#   location = "global"
#   hub      = module.non-prod_ncc_hub_spoke["host-non-prod-project1"].

#   linked_vpc_network {
#     uri                   = module.non-prod-network["internal-nonprod-xyz"].network.id
#     exclude_export_ranges = []
#     include_export_ranges = []
#   }
#   group = module.non-prod_ncc_hub_spoke["host-non-prod-project1"].trusted_group.id
# }

#TODO how to append project name to trusted group list - fix group attribut (submit ticket)



# data "google_network_connectivity_hub" "existing_hub" {
#   name     = "my-hub"        # the hub name
#   location = "us-central1"   # hub location (usually "global" or regional)
#   project  = "my-project-id" # project where hub exists
# }


# resource "google_network_connectivity_group" "trusted_group" {
#   #count   = length(var.trusted_projects) > 0 ? 1 : 0
#   project = "host-non-prod-project1"
#   name    = "default"
#   hub     = "projects/host-non-prod-project1/locations/global/hubs/non-prod-hub"
#   auto_accept {
#     auto_accept_projects = ["red-nonprod-xyz"]
#   }
# }


# data "google_projects" "all" {
#   filter     = "parent.type:folder parent.id:120125875258"
#   depends_on = [module.projects_service_project_factory]
# }

# output "project_id" {
#   value = [for p in data.google_projects.all.projects : p.project_id]
# }

# output "name" {
#   value = [for p in data.google_projects.all.projects : p.name]
# }
