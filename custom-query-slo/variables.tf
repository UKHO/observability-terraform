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

variable "index" {
  type        = string
  description = "Index pattern for the SLO queries"
}

variable "filter_query" {
  type        = string
  description = "KQL filter applied to both good and total events"
  default     = ""
}

variable "good_query" {
  type        = string
  description = "KQL query defining GOOD events"
}

variable "total_query" {
  type        = string
  description = "KQL query defining TOTAL events"
}

variable "timestamp_field" {
  type    = string
  default = "@timestamp"
}

variable "time_window" {
  type = object({
    duration = string
    type     = string
  })
  description = "Rolling time window (e.g., 7d, 30d)"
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
