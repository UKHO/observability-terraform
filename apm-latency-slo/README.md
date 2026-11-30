# Example Usage

```hcl
module "my_service_latency_slo" {
  source = "../../tf-modules/apm-latency-slo"

  name        = "My Service - P99 Latency"
  description = "Ensures my-service responds within 500ms"

  space_id = var.space_id

  environment      = "production"
  service          = "my-service"
  transaction_type = "request"
  transaction_name = "GET /api/health"
  index            = "metrics-apm*"
  threshold        = 500

  time_window = {
    duration = "30d"
    type     = "rolling"
  }

  budgeting_method = "timeslices"

  target           = 0.99
  timeslice_target = 0.99
  timeslice_window = "5m"

  tags = ["service:my-service", "team:platform"]
}
```
