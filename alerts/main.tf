terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

resource "elasticstack_kibana_alerting_rule" "alerts" {
  name         = var.name
  consumer     = var.consumer
  rule_type_id = var.rule_type_id
  interval     = var.interval
  params       = var.params_json

  enabled     = var.enabled
  space_id    = var.space_id
  tags        = var.tags
  notify_when = var.notify_when
  throttle    = var.throttle
  alert_delay = var.alert_delay
  rule_id     = var.rule_id

  dynamic "actions" {
    for_each = var.actions
    content {
      id     = actions.value.id
      group  = try(actions.value.group, null)
      params = actions.value.params_json

      dynamic "frequency" {
        for_each = (
          try(actions.value.notify_when, null) != null ||
          try(actions.value.throttle, null) != null ||
          try(actions.value.summary, null) != null
        ) ? [1] : []

        content {
          notify_when = try(actions.value.notify_when, null)
          throttle    = try(actions.value.throttle, null)
          summary     = try(actions.value.summary, null)
        }
      }

      dynamic "alerts_filter" {
        for_each = (
          try(actions.value.alerts_filter_kql, null) != null ||
          try(actions.value.alerts_filter_timeframe, null) != null
        ) ? [1] : []

        content {
          kql = try(actions.value.alerts_filter_kql, null)

          dynamic "timeframe" {
            for_each = try(actions.value.alerts_filter_timeframe, null) != null ? [actions.value.alerts_filter_timeframe] : []
            content {
              days        = try(timeframe.value.days, null)
              hours_start = try(timeframe.value.hours_start, null)
              hours_end   = try(timeframe.value.hours_end, null)
              timezone    = try(timeframe.value.timezone, null)
            }
          }
        }
      }
    }
  }
}
