provider "elasticstack" {
  elasticsearch {
    endpoints = [var.elasticsearch_endpoint]
    api_key   = var.elasticsearch_api_key
  }

  kibana {
    endpoints = [var.kibana_endpoint]
    api_key   = var.kibana_api_key
  }
}

module "example_space" {
  source = "../../kibana-space"

  space_name    = "Example Operations"
  solution_view = "classic"
  space_color   = "#4F6D7A"
}

module "example_availability_slo" {
  source = "../../apm-availability-slo"

  name             = "Example Availability"
  space_id         = module.example_space.space_id
  environment      = "example"
  service          = "example-service"
  transaction_type = "request"
  transaction_name = "GET /example"
  time_window      = { duration = "30d", type = "rolling" }
  target           = 0.99
}

module "example_latency_slo" {
  source = "../../apm-latency-slo"

  name             = "Example Latency"
  space_id         = module.example_space.space_id
  environment      = "example"
  service          = "example-service"
  transaction_type = "request"
  transaction_name = "GET /example"
  threshold        = 500
  time_window      = { duration = "30d", type = "rolling" }
  target           = 0.99
}

module "example_custom_query_slo" {
  source = "../../custom-query-slo"

  name        = "Example Event SLO"
  space_id    = module.example_space.space_id
  index       = "example-events-*"
  good_query  = "event.outcome : \"success\""
  total_query = "*"
  time_window = { duration = "30d", type = "rolling" }
  target      = 0.99
}

module "example_browser_synthetic" {
  source = "../../browser-synthetic"

  name              = "Example Browser Check"
  enabled           = true
  schedule          = 5
  locations         = ["us_central"]
  private_locations = []
  space_id          = module.example_space.space_id
  namespace         = "example"
  retest_on_failure = true
  screenshot_on     = "only-on-failure"
  alert_status      = true
  url               = "https://example.invalid/"
  assert_text       = "Example"
  service_name      = "example-service"
}

module "example_http_synthetic" {
  source = "../../httpping-synthetic"

  name              = "Example HTTP Check"
  enabled           = true
  schedule          = 5
  locations         = ["us_central"]
  private_locations = []
  space_id          = module.example_space.space_id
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

module "example_icmp_synthetic" {
  source = "../../icmpping-synthetic"

  name              = "Example ICMP Check"
  enabled           = true
  schedule          = 5
  locations         = ["us_central"]
  private_locations = []
  space_id          = module.example_space.space_id
  namespace         = "example"
  retest_on_failure = true
  alert_status      = true
  alert_tls         = true
  timeout           = 30
  host              = "example.invalid"
}

module "example_data_view" {
  source = "../../kibana-dataview"

  space_id        = module.example_space.space_id
  name            = "Example Events"
  title           = "example-events-*"
  time_field_name = "@timestamp"
}

module "example_default_data_view" {
  source = "../../kibana-default-dataview"

  space_id     = module.example_space.space_id
  data_view_id = module.example_data_view.data_view_id
}

module "example_role_mapping" {
  source = "../../kibana-role-mappings"

  role_name         = "example-read-role"
  role_description  = "Example read-only role"
  role_mapping_name = "example-read-mapping"
  group_name        = "example-identity-group"
  space_id          = module.example_space.space_id
  index_names       = ["example-index-*"]
  index_privileges  = ["read"]
  kibana_base       = ["read"]
}

module "example_webhook" {
  source = "../../webhook-connector"

  name     = "Example Webhook"
  space_id = module.example_space.space_id
  config_json = jsonencode({
    url     = "https://example.invalid/webhook"
    method  = "post"
    hasAuth = false
    headers = {
      "Content-Type" = "application/json"
    }
  })
}

module "example_alert" {
  source = "../../alerts"

  name         = "Example SLO Burn Rate"
  consumer     = "alerts"
  rule_type_id = "slo.rules.burnRate"
  interval     = "5m"
  params_json = jsonencode({
    sloId        = split("/", module.example_latency_slo.slo_id)[1]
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
  space_id = module.example_space.space_id
  actions = [{
    id          = module.example_webhook.connector_id
    group       = "slo.burnRate.alert"
    params_json = jsonencode({ body = "Example alert for {{rule.name}}" })
  }]
}