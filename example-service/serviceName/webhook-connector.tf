module "example_webhook" {
  source = "../../webhook-connector"

  name     = "serviceName Webhook"
  space_id = "default"
  config_json = jsonencode({
    url     = "https://example.invalid/webhook"
    method  = "post"
    hasAuth = false
    headers = {
      "Content-Type" = "application/json"
    }
  })
}