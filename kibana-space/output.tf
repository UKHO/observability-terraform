output "space_id" {
  description = "Kibana space id"
  value       = elasticstack_kibana_space.space.space_id
}

output "name" {
  description = "Kibana space display name"
  value       = elasticstack_kibana_space.space.name
}

output "description" {
  description = "Kibana space description"
  value       = elasticstack_kibana_space.space.description
}

output "initials" {
  description = "Kibana space initials"
  value       = elasticstack_kibana_space.space.initials
}

output "solution" {
  description = "Kibana solution view"
  value       = elasticstack_kibana_space.space.solution
}

