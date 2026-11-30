module "example_icmp_synthetic" {
  source = "../../icmpping-synthetic"

  name              = "Example ICMP Check"
  enabled           = true
  schedule          = 5
  locations         = ["us_central"]
  private_locations = []
  space_id          = "default"
  namespace         = "example"
  retest_on_failure = true
  alert_status      = true
  alert_tls         = true
  timeout           = 30
  host              = "example.invalid"
}