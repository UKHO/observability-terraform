terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.11.0"
    }
  }
}

resource "elasticstack_kibana_slo" "apm-latency-slo" {
  name        = var.name
  description = var.description

  space_id = var.space_id

  time_window {
    duration = var.time_window.duration
    type     = var.time_window.type
  }

  budgeting_method = var.budgeting_method

  apm_latency_indicator {
    environment      = var.environment
    service          = var.service
    transaction_type = var.transaction_type
    transaction_name = var.transaction_name
    index            = var.index
    threshold        = var.threshold
    filter           = var.filter
  }

  group_by = var.group_by

  objective {
    target           = var.target
    timeslice_target = var.timeslice_target
    timeslice_window = var.timeslice_window
  }

  tags = var.tags
}
