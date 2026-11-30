terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

locals {
  effective_kibana_spaces = length(var.kibana_spaces) > 0 ? var.kibana_spaces : [
    {
      spaces   = [var.space_id]
      base     = var.kibana_base
      features = var.kibana_features
    }
  ]
  effective_index_rules = var.index_rules != null ? var.index_rules : [
    {
      names          = var.index_names
      privileges     = var.index_privileges
      granted_fields = null
      denied_fields  = null
      document_query = null
    }
  ]
}

resource "elasticstack_kibana_security_role" "this" {
  name        = var.role_name
  description = var.role_description

  elasticsearch {
    dynamic "indices" {
      for_each = local.effective_index_rules
      content {
        names      = indices.value.names
        privileges = indices.value.privileges
        query      = trimspace(try(indices.value.document_query, "")) != "" ? indices.value.document_query : null

        dynamic "field_security" {
          for_each = (
            length(try(indices.value.granted_fields, [])) > 0 ||
            length(try(indices.value.denied_fields, [])) > 0
          ) ? [1] : []
          content {
            grant  = length(try(indices.value.granted_fields, [])) > 0 ? indices.value.granted_fields : null
            except = length(try(indices.value.denied_fields, [])) > 0 ? indices.value.denied_fields : null
          }
        }
      }
    }
  }

  dynamic "kibana" {
    for_each = local.effective_kibana_spaces
    content {
      spaces = kibana.value.spaces
      base   = length(kibana.value.base) > 0 ? kibana.value.base : null

      dynamic "feature" {
        for_each = kibana.value.features
        content {
          name       = feature.key
          privileges = feature.value
        }
      }
    }
  }
}

resource "elasticstack_elasticsearch_security_role_mapping" "this" {
  depends_on = [elasticstack_kibana_security_role.this]
  name       = var.role_mapping_name
  enabled    = true

  roles = [
    elasticstack_kibana_security_role.this.name
  ]

  rules = jsonencode({
    field = {
      groups = var.group_name
    }
  })
}
