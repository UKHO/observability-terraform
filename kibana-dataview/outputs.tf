output "id" {
  value = elasticstack_kibana_data_view.dv.id
}

output "data_view_id" {
  value = elasticstack_kibana_data_view.dv.data_view.id
}

output "name" {
  value = var.name
}