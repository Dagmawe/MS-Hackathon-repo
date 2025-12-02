variable "project_id" {
  type = string
}

variable "name" {
  type = string
}

variable "firewall_policy" {
  type     = string
  nullable = true
}

variable "vpc_id" {
  type = string
}
