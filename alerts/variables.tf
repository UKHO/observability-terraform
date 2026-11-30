variable "name" {
  type        = string
  description = "Rule name"
}

variable "consumer" {
  type        = string
  default     = "alerts"
  description = "Owning Kibana app/feature (for example: alerts, observability, stackAlerts)"
}

variable "rule_type_id" {
  type        = string
  description = "Kibana rule type ID (for example: .index-threshold)"
}

variable "interval" {
  type        = string
  description = "Rule check interval (for example: 1m, 5m)"
}

variable "params_json" {
  type        = string
  description = "JSON-encoded rule params"
}

variable "enabled" {
  type        = bool
  default     = true
  description = "Whether the alert rule is enabled"
}

variable "space_id" {
  type        = string
  default     = null
  description = "Kibana space ID"
}

variable "tags" {
  type        = set(string)
  default     = []
  description = "Tags applied to the alert rule"
}

variable "notify_when" {
  type        = string
  default     = null
  description = "Rule-level notify policy (deprecated in newer Kibana, prefer action frequency)"
}

variable "throttle" {
  type        = string
  default     = null
  description = "Rule-level throttle interval (deprecated in newer Kibana)"
}

variable "alert_delay" {
  type        = number
  default     = null
  description = "Consecutive runs required before opening an alert"
}

variable "rule_id" {
  type        = string
  default     = null
  description = "Custom rule ID"
}

variable "actions" {
  type = list(object({
    id          = string
    params_json = string

    group       = optional(string)
    notify_when = optional(string)
    throttle    = optional(string)
    summary     = optional(bool)

    alerts_filter_kql = optional(string)
    alerts_filter_timeframe = optional(object({
      days        = optional(list(number))
      hours_start = optional(string)
      hours_end   = optional(string)
      timezone    = optional(string)
    }))
  }))
  default     = []
  description = "Optional action connectors and per-action notification settings"
}
