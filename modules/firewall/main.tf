# module "policy" {
#   source      = "/Users/dlegesse/Documents/PSO/Morgan Stanley/MS_test_env/modules/policy"
#   project_id  = var.project_id
#   name        = var.policy_name
#   description = var.description
# }

resource "google_compute_network_firewall_policy" "policy" {
  name        = var.policy_name
  description = var.description
  project     = var.project_id
}


resource "google_compute_network_firewall_policy_association" "vpc_association" {
  for_each          = var.vpc_id != [] ? { for index, vpc in var.vpc_id : index => vpc } : {}
  name              = "var.associate_name-${each.key}"
  project           = var.project_id
  firewall_policy   = google_compute_network_firewall_policy.policy.id
  attachment_target = each.value
}



