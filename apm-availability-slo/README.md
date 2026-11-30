# Example Usage

```hcl
module "my_service_availability_slo" {
  source = "../../tf-modules/apm-availability-slo"

  name        = "My Service - Availability"
  description = "Ensures my-service request success rate"

  space_id = var.space_id

  environment      = "production"
  service          = "my-service"
  transaction_type = "request"
  transaction_name = "GET /api/health"
  index            = "metrics-apm*"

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
