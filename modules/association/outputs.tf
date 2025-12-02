output "association_name" {
  value = google_compute_network_firewall_policy_association.vpc_association.name
  # Note: will be known after apply if created
  depends_on = [google_compute_network_firewall_policy_association.vpc_association]
}
