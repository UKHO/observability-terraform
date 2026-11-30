module "example_custom_query_slo" {
  source = "../../custom-query-slo"

  name        = "Example Event SLO"
  space_id    = "default"
  index       = "example-events-*"
  good_query  = "event.outcome : \"success\""
  total_query = "*"
  time_window = { duration = "30d", type = "rolling" }
  target      = 0.99
}