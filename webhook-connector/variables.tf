variable "name" {
  type        = string
  description = "Name of the Kibana action connector."
}

variable "connector_type_id" {
  type        = string
  description = "Kibana connector type ID. Use '.webhook' for a webhook connector."
  default     = ".webhook"

  validation {
    condition     = trimspace(var.connector_type_id) != ""
    error_message = "connector_type_id must not be empty."
  }
}

variable "space_id" {
  type        = string
  description = "Kibana space ID in which the connector should be created. Defaults to 'default'."
  default     = "default"
}

variable "config_json" {
  type        = string
  description = "JSON-encoded configuration for the connector. This must match the connector type requirements."

  validation {
    condition     = can(jsondecode(var.config_json))
    error_message = "config_json must be valid JSON."
  }
}

variable "secrets_json" {
  type        = string
  description = "Optional JSON-encoded secrets for the connector. Omit or set null if the connector does not require secrets."
  default     = null
  nullable    = true

  validation {
    condition     = var.secrets_json == null || can(jsondecode(var.secrets_json))
    error_message = "secrets_json must be valid JSON when set."
  }
}
