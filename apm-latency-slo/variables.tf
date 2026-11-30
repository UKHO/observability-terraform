variable "name" {
  type        = string
  description = "Name of the SLO"
}

variable "description" {
  type    = string
  default = ""
}

variable "space_id" {
  type        = string
  description = "Kibana space ID"
}

variable "environment" {
  type        = string
  description = "APM environment (e.g., production)"
}

variable "service" {
  type        = string
  description = "APM service name"
}

variable "transaction_type" {
  type        = string
  description = "APM transaction type (e.g., request)"
}

variable "transaction_name" {
  type        = string
  description = "APM transaction name (e.g., GET /api/health)"
}

variable "index" {
  type        = string
  description = "Index pattern for APM metrics (e.g., metrics-apm*)"
  default     = "metrics-apm*"
}

variable "threshold" {
  type        = number
  description = "Latency threshold in milliseconds. Requests below this value are counted as good."
}

variable "filter" {
  type        = string
  description = "Optional KQL filter applied to the indicator"
  default     = null
}

variable "time_window" {
  type = object({
    duration = string
    type     = string
  })
  description = "Time window for the SLO (e.g., { duration = \"30d\", type = \"rolling\" })"
}

variable "budgeting_method" {
  type    = string
  default = "occurrences"
}

variable "target" {
  type        = number
  description = "SLO target (e.g., 0.99)"
}

variable "timeslice_target" {
  type    = number
  default = null
}

variable "timeslice_window" {
  type    = string
  default = null
}

variable "tags" {
  type    = list(string)
  default = []
}

variable "group_by" {
  type        = list(string)
  default     = []
  description = "Add grouping of the metrics"
}
