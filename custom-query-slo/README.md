# Example Usage

module "api_availability_slo" {
  source = "./modules/custom-query-slo"

  name        = "api-availability"
  description = "API availability based on 2xx responses"

  index = "logs-api-*"

  good_query  = "http.status_code >= 200 and http.status_code < 300"
  total_query = "http.status_code >= 100"

  timestamp_field = "@timestamp"

  time_window = "30d"
  budgeting_method = "occurrences"

  target = 0.995

  tags = ["service:api", "team:platform"]
}
