module "dns_zone" {
  source                             = "../modules/dns"
  for_each                           = var.dns_zones
  name                               = each.key
  domain                             = each.value.domain
  project_id                         = each.value.project_id
  type                               = each.value.type
  private_visibility_config_networks = each.value.private_visibility_config_networks
  target_name_server_addresses       = each.value.target_name_server_addresses
  target_network                     = each.value.target_network
  dnssec_config                      = each.value.dnssec_config
  description                        = each.value.description
  labels                             = each.value.labels
  default_key_specs_key              = each.value.default_key_specs_key
  default_key_specs_zone             = each.value.default_key_specs_zone
  force_destroy                      = each.value.force_destroy
  service_namespace_url              = each.value.service_namespace_url
  recordsets                         = each.value.recordsets
  enable_logging                     = each.value.enable_logging
  depends_on                         = [module.projects_service_project_factory]
}

