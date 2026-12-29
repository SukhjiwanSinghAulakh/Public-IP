variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition = contains(
      ["dev", "uat", "prod"],
      lower(var.environment)
    )
    error_message = "Environment must be dev, uat, or prod."
  }
}
variable "public_ips" {
  description = "Azure Public IP configuration"

  type = map(object({

    name                = string
    resource_group_name = string
    location            = string
    allocation_method = optional(string, "Static")
    sku               = optional(string, "Standard")

    zones                   = optional(list(string), [])
    ip_version              = optional(string, "IPv4")
    domain_name_label       = optional(string)
    idle_timeout_in_minutes = optional(number, 4)

    tags = optional(map(string), {})

    prevent_destroy = optional(bool, false)

    timeouts = optional(object({
      create = optional(string, "90m")
      read   = optional(string, "5m")
      update = optional(string, "90m")
      delete = optional(string, "90m")
    }), {})
  }))
}
