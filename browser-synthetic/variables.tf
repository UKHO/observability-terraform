variable "name" {
  type        = string
  description = "Name of the synthetic test"
}

variable "enabled" {
  type        = bool
  description = "Enable the synthetic test"
}

variable "schedule" {
  type        = number
  description = "Run frequency in minutes (1, 3, 5, 10, 15, 30, 60, 120, 240)"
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
  description = "Additional user-defined tags"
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

variable "screenshot_on" {
  type        = string
  description = "Screenshot behaviour: 'on', 'off', 'only-on-failure'"
}

variable "alert_status" {
  type        = bool
  description = "Status alerting mode"
}

variable "url" {
  type        = string
  description = "Website URL to test"
}

variable "assert_text" {
  type        = string
  description = "Text that must appear on the page"
}

variable "playwright_script" {
  type        = string
  description = "Custom Playwright inline script. If provided, url and assert_text are not required."
  default     = null
}

variable "service_name" {
  type        = string
  description = "Corresponds to the service.name ECS field from APM. Set this to enable integrations between APM and Synthetics data"
}
