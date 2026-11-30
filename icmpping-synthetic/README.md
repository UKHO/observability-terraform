# Example Usage

module "icmp_ping" {
  source = "./tf-modules/icmpping-synthetic"

  name     = "server-ping"
  enabled  = true
  schedule = 5

  locations = [
    "us_central",
    "eu_west"
  ]

  host = "example.com"
  wait = 1

  tags = ["prod", "uptime"]

  space_id  = "default"
  namespace = "prod"
}
