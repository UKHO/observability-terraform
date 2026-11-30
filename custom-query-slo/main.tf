terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.11.0"
    }
  }
}

resource "elasticstack_kibana_slo" "custom-query-slo" {
  name        = var.name
  description = var.description

  space_id = var.space_id

  time_window {
    duration = var.time_window.duration
    type     = var.time_window.type
  }

  budgeting_method = var.budgeting_method

  kql_custom_indicator {
    index           = var.index
    filter          = var.filter_query
    good            = var.good_query
    total           = var.total_query
    timestamp_field = var.timestamp_field
  }

  group_by = var.group_by

  objective {
    target           = var.target
    timeslice_target = var.timeslice_target
    timeslice_window = var.timeslice_window
  }

  tags = var.tags
}
