terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

resource "elasticstack_kibana_data_view" "dv" {
  space_id = var.space_id

  data_view = {
    name            = var.name
    title           = var.title
    time_field_name = var.time_field_name
    allow_no_index  = var.allow_no_index
  }
}