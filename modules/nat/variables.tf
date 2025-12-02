variable "project_id" {
  description = "The project ID where the Cloud NAT resources will be created."
  type        = string
}

variable "router_name" {
  description = "The name of the Cloud Router to attach NAT(s) to."
  type        = string
}

variable "router_region" {
  description = "The region where the Cloud Router and NAT(s) will be created."
  type        = string
}

variable "nats" {
  description = <<EOT
List of NAT configurations. Each element should be an object with the following keys:

- name : (string) Name of the NAT gateway.
- nat_ip_allocate_option : (string, optional) AUTO_ONLY or MANUAL_ONLY. Defaults to AUTO_ONLY unless nat_ips is set.
- nat_ips : (list(string), optional) List of external IP self_links to use.
- drain_nat_ips : (list(string), optional) External IP self_links to drain.
- min_ports_per_vm : (number, optional) Minimum ports allocated per VM.
- max_ports_per_vm : (number, optional) Maximum ports allocated per VM.
- udp_idle_timeout_sec : (number, optional) UDP idle timeout (in seconds).
- icmp_idle_timeout_sec : (number, optional) ICMP idle timeout (in seconds).
- tcp_established_idle_timeout_sec : (number, optional) TCP established idle timeout (in seconds).
- tcp_transitory_idle_timeout_sec : (number, optional) TCP transitory idle timeout (in seconds).
- tcp_time_wait_timeout_sec : (number, optional) TCP time wait timeout (in seconds).
- enable_endpoint_independent_mapping : (bool, optional) Enable endpoint independent mapping.
- enable_dynamic_port_allocation : (bool, optional) Enable dynamic port allocation.

- log_config : (object) with:
  - enable : (bool) Whether to enable logging.
  - filter : (string) Logging filter ("ALL", "ERRORS_ONLY", etc.).

- subnetworks : (list(object)) List of subnetwork blocks, each with:
  - name : (string) Subnetwork self_link or name.
  - source_ip_ranges_to_nat : (string) Which ranges to NAT ("ALL_IP_RANGES", etc.).
  - secondary_ip_range_names : (list(string), optional) Secondary ranges to NAT.

- rules : (list(object)) List of NAT rules, each with:
  - rule_number : (number) Priority for the rule.
  - match : (string) CEL expression that defines the traffic match condition.
  - description : (string, optional) Description of the rule.
  - action : (object) with optional keys:
    - source_nat_active_ips : (list(string))
    - source_nat_drain_ips : (list(string))
    - source_nat_active_ranges : (list(string))
    - source_nat_drain_ranges : (list(string))
EOT

  type = list(object({
    name                                = string
    nat_ip_allocate_option              = optional(string)
    nat_ips                             = optional(list(string))
    drain_nat_ips                       = optional(list(string))
    min_ports_per_vm                    = optional(number)
    max_ports_per_vm                    = optional(number)
    udp_idle_timeout_sec                = optional(number)
    icmp_idle_timeout_sec               = optional(number)
    tcp_established_idle_timeout_sec    = optional(number)
    tcp_transitory_idle_timeout_sec     = optional(number)
    tcp_time_wait_timeout_sec           = optional(number)
    enable_endpoint_independent_mapping = optional(bool)
    enable_dynamic_port_allocation      = optional(bool)

    log_config = object({
      enable = bool
      filter = string
    })

    subnetworks = list(object({
      name                     = string
      source_ip_ranges_to_nat  = list(string)
      secondary_ip_range_names = optional(list(string))
    }))

    rules = list(object({
      rule_number = number
      match       = string
      description = optional(string)
      action = object({
        source_nat_active_ips    = optional(list(string))
        source_nat_drain_ips     = optional(list(string))
        source_nat_active_ranges = optional(list(string))
        source_nat_drain_ranges  = optional(list(string))
      })
    }))
  }))
}
