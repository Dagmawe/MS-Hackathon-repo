module "non-prod-network" {
  source   = "../modules/vpc"
  for_each = { for idx, net in var.networks : "${net.project_id}-${net.network_name}" => net }

  project_id                   = each.value.project_id
  network_name                 = each.value.network_name
  auto_create_subnetworks      = each.value.auto_create_subnetworks
  routing_mode                 = each.value.routing_mode
  description                  = each.value.description
  bgp_best_path_selection_mode = each.value.bgp_best_path_selection_mode
  bgp_always_compare_med       = each.value.bgp_always_compare_med
  depends_on                   = [module.projects_service_project_factory]
}

module "subnets" {
  source   = "../modules/subnets"
  for_each = { for idx, subnet in var.subnets : "${subnet.project_id}-${coalesce(subnet.network_name, tostring(idx))}" => subnet }

  project_id       = each.value.project_id
  network_name     = each.value.network_name
  subnets          = each.value.subnet
  secondary_ranges = each.value.secondary_ranges
  depends_on       = [module.non-prod-network]
}

resource "google_logging_project_bucket_config" "log_bucket" {
  project        = "host-np-project1"
  location       = "global"
  retention_days = 30
  bucket_id      = "my-log-bucket"
}

resource "google_logging_project_sink" "example" {
  name    = "my-log-sink"
  project = "host-np-project1"

  # Example: route logs to a storage bucket
  #destination = "storage.googleapis.com/log_bucket_0012"
  destination = "logging.googleapis.com/projects/host-np-project1/locations/global/buckets/${google_logging_project_bucket_config.log_bucket.bucket_id}"

  # IMPORTANT: This enables writer_identity creation
  unique_writer_identity = true

  # Example filter
  filter = "severity >= ERROR"
}

