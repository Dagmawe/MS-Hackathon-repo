# output "firewall_association" {
#   value = google_compute_network_firewall_policy_association.vpc_association
# }

output "id" {
  value = google_compute_network_firewall_policy.policy.id

}
