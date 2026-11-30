terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

resource "elasticstack_kibana_default_data_view" "default" {
  space_id     = var.space_id
  data_view_id = var.data_view_id
  force        = var.force
}
