terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

resource "elasticstack_kibana_space" "space" {
  space_id    = lower(replace(var.space_name, " ", ""))
  name        = var.space_name
  description = "${var.space_name} team space"
  color       = var.space_color
  initials    = substr(var.space_name, 0, 1)
  solution    = var.solution_view
}