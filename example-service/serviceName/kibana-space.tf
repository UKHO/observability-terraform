module "example_space" {
  source = "../../kibana-space"

  space_name    = "serviceName Operations"
  solution_view = "classic"
  space_color   = "#4F6D7A"
}