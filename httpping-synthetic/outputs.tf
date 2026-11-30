output "synthetics_test_id" {
  value       = elasticstack_kibana_synthetics_monitor.httpping.id
  description = "ID of the synthetics test"
}

output "synthetics_test_name" {
  value       = elasticstack_kibana_synthetics_monitor.httpping.name
  description = "Name of the synthetics test"
}

output "synthetics_test_enabled" {
  value       = elasticstack_kibana_synthetics_monitor.httpping.enabled
  description = "Whether the test is enabled"
}

output "synthetics_test_urls" {
  value       = elasticstack_kibana_synthetics_monitor.httpping.http.url
  description = "URLs tested"
}

output "synthetics_test_schedule" {
  value       = elasticstack_kibana_synthetics_monitor.httpping.schedule
  description = "Schedule of the test"
}
