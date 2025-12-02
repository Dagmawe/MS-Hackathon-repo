variable "project_factory" {
  type = list(object({
    name                           = string
    project_id                     = string
    folder_id                      = string
    billing_account                = string
    auto_create_network            = optional(bool, false)
    deletion_policy                = optional(string, "PREVENT")
    labels                         = optional(map(string), {})
    org_id                         = optional(string, null)
    enable_shared_vpc_host_project = optional(bool, false)
    # enable_shared_vpc_service_project = optional(bool, false)
    # shared_vpc                        = optional(string, null)
    # service_project                   = optional(string, null)
  }))
  description = "Configuration for the project factory module."
  default     = []
}
