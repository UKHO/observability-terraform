module "example_availability_slo" {
  source = "../../apm-availability-slo"

  name             = "Example Availability"
  space_id         = "default"
  environment      = "example"
  service          = "serviceName"
  transaction_type = "request"
  transaction_name = "GET /example"
  time_window      = { duration = "30d", type = "rolling" }
  target           = 0.99
}