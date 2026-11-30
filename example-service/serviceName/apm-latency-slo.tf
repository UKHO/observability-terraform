module "example_latency_slo" {
  source = "../../apm-latency-slo"

  name             = "Example Latency"
  space_id         = "default"
  environment      = "example"
  service          = "serviceName"
  transaction_type = "request"
  transaction_name = "GET /example"
  threshold        = 500
  time_window      = { duration = "30d", type = "rolling" }
  target           = 0.99
}