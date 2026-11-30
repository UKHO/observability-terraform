# Example Usage

module "http_ping" {
  source = "./modules/http-ping-synthetic"

  name     = "homepage-ping"
  enabled  = true
  schedule = "5m"

  locations = [
    "us_central",
    "eu_west"
  ]

  urls = ["https://example.com/health"]

  response_status = [200]

  tags = ["prod", "uptime"]

  space_id  = "default"
  namespace = "prod"
}
