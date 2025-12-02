output "id" {
  # The policy resource is a single instance in this module. Expose its id.
  value = google_compute_network_firewall_policy.policy.id
}
