resource "google_compute_router_nat" "nats" {
  for_each = {
    for n in var.nats :
    n.name => n
  }

  name                                = each.value.name
  project                             = var.project_id
  router                              = var.router_name
  region                              = var.router_region
  nat_ip_allocate_option              = coalesce(each.value.nat_ip_allocate_option, length(each.value.nat_ips) > 0 ? "MANUAL_ONLY" : "AUTO_ONLY")
  source_subnetwork_ip_ranges_to_nat  = coalesce(each.value.source_subnetwork_ip_ranges_to_nat, "ALL_SUBNETWORKS_ALL_IP_RANGES")
  nat_ips                             = each.value.nat_ips
  drain_nat_ips                       = each.value.drain_nat_ips
  min_ports_per_vm                    = each.value.min_ports_per_vm
  max_ports_per_vm                    = each.value.max_ports_per_vm
  udp_idle_timeout_sec                = each.value.udp_idle_timeout_sec
  icmp_idle_timeout_sec               = each.value.icmp_idle_timeout_sec
  tcp_established_idle_timeout_sec    = each.value.tcp_established_idle_timeout_sec
  tcp_transitory_idle_timeout_sec     = each.value.tcp_transitory_idle_timeout_sec
  tcp_time_wait_timeout_sec           = each.value.tcp_time_wait_timeout_sec
  enable_endpoint_independent_mapping = each.value.enable_endpoint_independent_mapping
  enable_dynamic_port_allocation      = each.value.enable_dynamic_port_allocation

  log_config {
    enable = each.value.log_config.enable
    filter = each.value.log_config.filter
  }

  dynamic "subnetwork" {
    for_each = each.value.subnetworks
    content {
      name                     = subnetwork.value.name
      source_ip_ranges_to_nat  = subnetwork.value.source_ip_ranges_to_nat
      secondary_ip_range_names = subnetwork.value.secondary_ip_range_names
    }
  }

  rules {
    rule_number = 100
    match       = ""
    action {
      source_nat_active_ips    = null
      source_nat_drain_ips     = null
      source_nat_active_ranges = null
      source_nat_drain_ranges  = null
    }
  }

  # dynamic "rules" {
  #   for_each = each.value.rules
  #   content {
  #     rule_number = rules.value.rule_number
  #     match       = rules.value.match
  #     description = rules.value.description
  #     action {
  #       source_nat_active_ips    = lookup(rules.value.action, "source_nat_active_ips", null)
  #       source_nat_drain_ips     = lookup(rules.value.action, "source_nat_drain_ips", null)
  #       source_nat_active_ranges = lookup(rules.value.action, "source_nat_active_ranges", null)
  #       source_nat_drain_ranges  = lookup(rules.value.action, "source_nat_drain_ranges", null)
  #     }
  #   }

  # }
}
