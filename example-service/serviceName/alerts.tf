module "example_alert" {
  source = "../../alerts"

  name         = "Example SLO Burn Rate"
  consumer     = "alerts"
  rule_type_id = "slo.rules.burnRate"
  interval     = "5m"
  space_id     = "default"
  params_json = jsonencode({
    sloId        = "replace-with-existing-slo-id"
    dependencies = []
    windows = [{
      id                   = "example-window"
      burnRateThreshold    = 3
      maxBurnRateThreshold = 30
      longWindow           = { value = 24, unit = "h" }
      shortWindow          = { value = 120, unit = "m" }
      actionGroup          = "slo.burnRate.alert"
    }]
  })
}