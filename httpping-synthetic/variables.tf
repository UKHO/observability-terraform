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

variable "urls" {
  type        = string
  description = "URL(s) to test"
}

variable "request_method" {
  type        = string
  description = "HTTP request method"
}

variable "request_headers" {
  type        = map(string)
  default     = {}
  description = "HTTP request headers"
}

variable "request_body" {
  type        = string
  default     = null
  description = "HTTP request body"
}

variable "response_status" {
  type        = list(number)
  default     = []
  description = "Expected HTTP status codes"
}

variable "response_body" {
  type        = string
  default     = null
  description = "Expected response body"
}

variable "response_headers" {
  type        = map(string)
  default     = {}
  description = "Expected response headers"
}

# -----------------------------
# NEW VARIABLES (added to match JSON)
# -----------------------------

variable "timeout" {
  type        = number
  description = "Timeout for the test in seconds"
}



variable "max_redirects" {
  type        = number
  description = "Maximum number of redirects"
}

variable "mode" {
  type        = string
  description = "Execution mode (e.g. any, all)"
}

variable "ipv4" {
  type        = bool
  description = "Enable IPv4"
}

variable "ipv6" {
  type        = bool
  description = "Enable IPv6"
}


