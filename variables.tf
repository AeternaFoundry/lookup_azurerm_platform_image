variable "platform_image_lookup" {
  description = <<EOT
Map of platform_image_lookup, attributes below
Required:
    - location
    - offer
    - publisher
    - sku
Optional:
    - version
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    location  = string
    offer     = string
    publisher = string
    sku       = string
    version   = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.platform_image_lookup : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

