module "example_http_synthetic" {
  source = "../../httpping-synthetic"

  name              = "Example HTTP Check"
  enabled           = true
  schedule          = 5
  locations         = ["us_central"]
  private_locations = []
  space_id          = "default"
  namespace         = "example"
  retest_on_failure = true
  alert_status      = true
  alert_tls         = true
  urls              = "https://example.invalid/health"
  request_method    = "GET"
  response_status   = [200]
  timeout           = 30
  max_redirects     = 5
  mode              = "any"
  ipv4              = true
  ipv6              = false
}