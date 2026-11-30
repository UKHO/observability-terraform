variable "role_name" {
  type        = string
  description = "Elastic role name"
}

variable "role_description" {
  type        = string
  description = "Elastic role description"
}

variable "role_mapping_name" {
  type        = string
  description = "Role mapping name"
}

variable "group_name" {
  type        = string
  description = "External identity group used in role mapping"
}

variable "space_id" {
  type        = string
  description = "Single Kibana space id. Use kibana_spaces instead for multiple spaces or different permissions per space."
  default     = null

  validation {
    condition     = (var.space_id != null) != (length(var.kibana_spaces) > 0)
    error_message = "Set either space_id or a non-empty kibana_spaces list, but not both."
  }
}

variable "kibana_spaces" {
  type = list(object({
    spaces   = list(string)
    base     = optional(list(string), [])
    features = optional(map(list(string)), {})
  }))
  description = "Per-space Kibana permissions. Each entry requires spaces and exactly one of base or features. Do not combine with the single-space inputs."
  default     = []
  nullable    = false

  validation {
    condition = alltrue([
      for entry in var.kibana_spaces :
      length(entry.spaces) > 0 && alltrue([
        for space in entry.spaces : try(trimspace(space) != "", false)
      ])
    ])
    error_message = "Each kibana_spaces entry must include at least one non-empty space id."
  }

  validation {
    condition = alltrue([
      for entry in var.kibana_spaces :
      (length(entry.base) == 1 && length(entry.features) == 0) ||
      (length(entry.base) == 0 && length(entry.features) > 0)
    ])
    error_message = "Each kibana_spaces entry must set exactly one base privilege or a non-empty features map, but not both."
  }

}

variable "index_names" {
  type        = list(string)
  description = "Elasticsearch index name patterns"
  default     = null
}

variable "index_privileges" {
  type        = list(string)
  description = "Elasticsearch index privileges"
  default     = null
}

variable "index_rules" {
  type = list(object({
    names          = list(string)
    privileges     = list(string)
    granted_fields = optional(list(string))
    denied_fields  = optional(list(string))
    document_query = optional(string)
  }))
  description = "Optional per-index privilege rules. Each entry maps index patterns to privileges and optional field/document restrictions."
  default     = null

  validation {
    condition = (
      var.index_rules == null ||
      alltrue([
        for rule in var.index_rules :
        length(rule.names) > 0 && length(rule.privileges) > 0
      ])
    )
    error_message = "Each index_rules entry must include at least one index name pattern and one privilege."
  }

  validation {
    condition = (
      (var.index_rules != null && var.index_names == null && var.index_privileges == null) ||
      (var.index_rules == null && var.index_names != null && var.index_privileges != null)
    )
    error_message = "Set either index_rules, or both index_names and index_privileges."
  }
}

variable "kibana_base" {
  type        = list(string)
  description = "Kibana base privileges, for example [\"read\"] or [\"all\"]"
  default     = []

  validation {
    condition     = length(var.kibana_base) <= 1
    error_message = "kibana_base must be empty or include one value."
  }
}

variable "kibana_features" {
  type        = map(list(string))
  description = "Kibana feature privileges keyed by feature name"
  default     = {}

  validation {
    condition     = length(var.kibana_spaces) == 0 || (length(var.kibana_base) == 0 && length(var.kibana_features) == 0)
    error_message = "Do not combine kibana_spaces with kibana_base or kibana_features; put permissions inside each kibana_spaces entry."
  }

  validation {
    condition = (
      length(var.kibana_spaces) > 0 ||
      (length(var.kibana_base) > 0 && length(var.kibana_features) == 0) ||
      (length(var.kibana_base) == 0 && length(var.kibana_features) > 0)
    )
    error_message = "Set exactly one of kibana_base or kibana_features when using space_id."
  }
}
