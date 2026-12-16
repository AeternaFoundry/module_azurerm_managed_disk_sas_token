variable "managed_disk_sas_tokens" {
  description = <<EOT
Map of managed_disk_sas_tokens, attributes below
Required:
    - access_level
    - duration_in_seconds
    - managed_disk_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    access_level        = string
    duration_in_seconds = number
    managed_disk_id     = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.managed_disk_sas_tokens : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_disk_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_disk_sas_tokens : (
        v.duration_in_seconds >= 30
      )
    ])
    error_message = "must be at least 30"
  }
  validation {
    condition = alltrue([
      for k, v in var.managed_disk_sas_tokens : (
        contains(["Read", "Write"], v.access_level)
      )
    ])
    error_message = "must be one of: \"Read\", \"Write\""
  }
}

