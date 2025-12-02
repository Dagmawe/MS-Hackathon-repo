
resource "google_compute_network_firewall_policy" "policy" {
  name        = var.name
  description = var.description
  project     = var.project_id
}
