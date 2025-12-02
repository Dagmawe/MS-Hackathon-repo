# module "policy" {
#   source                 = "/Users/dlegesse/Documents/PSO/Morgan Stanley/MS_test_env/modules/policy"
#   project_id             = "host-np-project1"
#   enable_firewall_policy = true
#   name                   = "non-prod-firewall-policy"
#   description            = "Firewall policy for non-prod environment"
# }

# module "policy_association" {
#   for_each        = { for index, vpc in ["projects/host-np-project1/global/networks/host-network", "projects/host-np-project1/global/networks/test-vpc"] : index => vpc }
#   source          = "/Users/dlegesse/Documents/PSO/Morgan Stanley/MS_test_env/modules/association"
#   project_id      = "host-np-project1"
#   name            = "association-non-prod-vpc${each.key}"
#   firewall_policy = module.policy.policy_id
#   vpc_id          = each.value #"projects/host-np-project1/global/networks/host-network"
# }


locals {
  vpc_ids = [for index, v in module.non-prod-network : v.network_id if v.project_id == "host-np-project1"]
}

module "firewall" {
  source         = "/Users/dlegesse/Documents/PSO/Morgan Stanley/MS_test_env/modules/firewall"
  project_id     = "host-np-project1"
  policy_name    = "non-prod-firewall-policy"
  associate_name = "association-non-prod-vpc"
  description    = "Firewall policy for non-prod environment"
  vpc_id         = local.vpc_ids
}

resource "google_compute_network_firewall_policy_rule" "deny_bad_egress" {
  # 1. Policy Reference
  # This links the rule to your existing Network Firewall Policy object.
  project         = "host-np-project1"
  firewall_policy = module.firewall.id
  priority        = 500
  action          = "deny"
  direction       = "EGRESS"

  match {
    # Specify the destination IP ranges to match
    dest_ip_ranges = ["198.51.100.0/24"]

    # Specify the protocols and ports to match
    layer4_configs {
      ip_protocol = "all"
    }
  }

  description = "Deny all outbound HTTP traffic to known bad external range."
}


# resource "google_compute_network_firewall_policy" "policy" {
#   count       = 1
#   name        = "non-prod-firewall-policy"
#   description = "Firewall policy for non-prod environment"
#   project     = "host-np-project1"
# }


# resource "google_compute_network_firewall_policy_association" "vpc_association" {
#   for_each          = { for index, vpc in ["projects/host-np-project1/global/networks/host-network", "projects/host-np-project1/global/networks/test-vpc"] : index => vpc }
#   project           = "host-np-project1"
#   name              = "association-non-prod-vpc-${each.key}"
#   firewall_policy   = google_compute_network_firewall_policy.policy[0].id
#   attachment_target = each.value
# }


