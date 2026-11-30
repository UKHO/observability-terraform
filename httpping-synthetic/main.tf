terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

resource "elasticstack_kibana_synthetics_monitor" "httpping" {
  name              = var.name
  enabled           = var.enabled
  space_id          = var.space_id
  namespace         = var.namespace
  schedule          = var.schedule
  locations         = length(var.locations) > 0 ? var.locations : null
  private_locations = length(var.private_locations) > 0 ? var.private_locations : null
  tags              = var.tags

  timeout = var.timeout

  retest_on_failure = var.retest_on_failure

  alert = {
    status = {
      enabled = var.alert_status
    },
    tls = {
      enabled = var.alert_tls
    }
  }



  http = {
    url             = var.urls
    method          = var.request_method
    request_headers = var.request_headers
    request_body    = var.request_body
    max_redirects   = var.max_redirects
    mode            = var.mode
    ipv4            = var.ipv4
    ipv6            = var.ipv6
  }

  lifecycle {
    ignore_changes = [
      alert.tls,
      alert.status
    ]
  }
}

