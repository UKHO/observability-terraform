variable "elasticsearch_endpoint" {
  type        = string
  description = "Elasticsearch endpoint for the example environment."
}

variable "kibana_endpoint" {
  type        = string
  description = "Kibana endpoint for the example environment."
}

variable "elasticsearch_api_key" {
  type        = string
  sensitive   = true
  description = "API key for Elasticsearch."
}

variable "kibana_api_key" {
  type        = string
  sensitive   = true
  description = "API key for Kibana."
}