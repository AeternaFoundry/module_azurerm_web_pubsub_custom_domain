variable "web_pubsub_custom_domains" {
  description = <<EOT
Map of web_pubsub_custom_domains, attributes below
Required:
    - domain_name
    - name
    - web_pubsub_custom_certificate_id
    - web_pubsub_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    domain_name                      = string
    name                             = string
    web_pubsub_custom_certificate_id = string
    web_pubsub_id                    = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_custom_domains : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_custom_domains : (
        can(regex("^(/[^/]+/[^/]+)+$", v.web_pubsub_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_custom_domains : (
        length(v.domain_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_custom_domains : (
        can(regex("^(/[^/]+/[^/]+)+$", v.web_pubsub_custom_certificate_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

