output "role_name" {
  description = "Created security role name"
  value       = elasticstack_kibana_security_role.this.name
}

output "role_mapping_name" {
  description = "Created security role mapping name"
  value       = elasticstack_elasticsearch_security_role_mapping.this.name
}
