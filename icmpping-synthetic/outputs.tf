output "synthetics_test_id" {
  value       = elasticstack_kibana_synthetics_monitor.icmpping.id
  description = "ID of the synthetics test"
}

output "synthetics_test_name" {
  value       = elasticstack_kibana_synthetics_monitor.icmpping.name
  description = "Name of the synthetics test"
}

output "synthetics_test_enabled" {
  value       = elasticstack_kibana_synthetics_monitor.icmpping.enabled
  description = "Whether the test is enabled"
}

output "synthetics_test_host" {
  value       = elasticstack_kibana_synthetics_monitor.icmpping.icmp.host
  description = "Host tested"
}

output "synthetics_test_schedule" {
  value       = elasticstack_kibana_synthetics_monitor.icmpping.schedule
  description = "Schedule of the test"
}
