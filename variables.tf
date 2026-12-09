variable "recovery_services_vault_resource_guard_associations" {
  description = <<EOT
Map of recovery_services_vault_resource_guard_associations, attributes below
Required:
    - resource_guard_id
    - vault_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    resource_guard_id = string
    vault_id          = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

