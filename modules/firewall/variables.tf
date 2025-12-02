variable "project_id" {
  type = string
}
variable "associate_name" {
  type = string
}

variable "enable_firewall_policy" {
  description = "Enable the creation of firewall policy"
  type        = bool
  default     = false
}

variable "policy_name" {
  type = string
}

variable "description" {
  type    = string
  default = "associated firewall policy"
}

variable "vpc_id" {
  type    = list(string)
  default = []
}
