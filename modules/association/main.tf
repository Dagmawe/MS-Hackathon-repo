resource "google_compute_firewall_policy_association" "vpc_association" {
  name              = var.name
  firewall_policy   = var.firewall_policy
  attachment_target = var.vpc_id
}


