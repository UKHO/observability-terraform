terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

resource "elasticstack_kibana_action_connector" "this" {
  name              = var.name
  connector_type_id = var.connector_type_id
  space_id          = var.space_id
  config            = var.config_json
  secrets           = var.secrets_json

  lifecycle {
    ignore_changes = [config, secrets]
  }
}
