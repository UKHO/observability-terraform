output "connector_id" {
  description = "The ID of the created Elastic connector."
  value       = elasticstack_kibana_action_connector.this.id
}

output "connector_name" {
  description = "The name of the created Elastic connector."
  value       = elasticstack_kibana_action_connector.this.name
}

output "connector_type_id" {
  description = "The type ID of the created connector."
  value       = elasticstack_kibana_action_connector.this.connector_type_id
}

output "space_id" {
  description = "The Kibana space ID used when creating the connector."
  value       = elasticstack_kibana_action_connector.this.space_id
}
