output "alert_rule_id" {
  value       = elasticstack_kibana_alerting_rule.alerts.id
  description = "Generated ID for the alert rule"
}

output "alert_rule_name" {
  value       = elasticstack_kibana_alerting_rule.alerts.name
  description = "Alert rule name"
}

output "alert_rule_enabled" {
  value       = elasticstack_kibana_alerting_rule.alerts.enabled
  description = "Whether the alert rule is enabled"
}
