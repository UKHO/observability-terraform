module "example_default_data_view" {
  source = "../../kibana-default-dataview"

  space_id     = "default"
  data_view_id = "replace-with-existing-data-view-id"
}