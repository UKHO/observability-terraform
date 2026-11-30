module "example_browser_synthetic" {
  source = "../../browser-synthetic"

  name              = "Example Browser Check"
  enabled           = true
  schedule          = 5
  locations         = ["us_central"]
  private_locations = []
  space_id          = "default"
  namespace         = "example"
  retest_on_failure = true
  screenshot_on     = "only-on-failure"
  alert_status      = true
  url               = "https://example.invalid/"
  assert_text       = "Example"
  service_name      = "serviceName"
}