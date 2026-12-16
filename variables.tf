variable "data_factory_customer_managed_keys" {
  description = <<EOT
Map of data_factory_customer_managed_keys, attributes below
Required:
    - customer_managed_key_id
    - data_factory_id
Optional:
    - user_assigned_identity_id
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    customer_managed_key_id   = string
    data_factory_id           = string
    user_assigned_identity_id = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_customer_managed_keys : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_customer_managed_keys : (
        v.user_assigned_identity_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.user_assigned_identity_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

