module "example_data_view" {
  source = "../../kibana-dataview"

  space_id        = "default"
  name            = "Example Events"
  title           = "example-events-*"
  time_field_name = "@timestamp"
}