terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

resource "elasticstack_kibana_synthetics_monitor" "icmpping" {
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

  icmp = {
    host = var.host
    wait = var.wait
  }

  lifecycle {
    ignore_changes = [
      alert.tls,
      alert.status
    ]
  }
}
