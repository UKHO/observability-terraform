variable "name" {
  type        = string
  description = "Name of the synthetics test"
}

variable "enabled" {
  type        = bool
  description = "Whether the test is enabled"
}

variable "schedule" {
  type        = number
  description = "Schedule in minutes (1, 3, 5, 10, 15, 30, 60, 120, 240)"
}

variable "locations" {
  type        = list(string)
  description = "List of private or managed locations"
}

variable "private_locations" {
  type        = list(string)
  description = "List of private or managed locations"
}

variable "tags" {
  type        = list(string)
  default     = []
  description = "User-defined tags"
}

variable "space_id" {
  type        = string
  description = "Kibana space ID"
}

variable "namespace" {
  type        = string
  description = "Data stream namespace"
  default     = "techsys_solarwinds_poc"
}

variable "retest_on_failure" {
  type        = bool
  description = "Enable retest on failure"
}

variable "alert_status" {
  type        = bool
  description = "Status alerting mode"
}

variable "alert_tls" {
  type        = bool
  description = "TLS alerting mode"
}

variable "timeout" {
  type        = number
  description = "Timeout for the test in seconds"
}

variable "host" {
  type        = string
  description = "Host to ping; can be an IP address or a hostname"
}

variable "wait" {
  type        = number
  default     = 1
  description = "Wait time in seconds between pings"
}
