mock_provider "elasticstack" {}

variables {
  role_name         = "Test_MultiSpace"
  role_description  = "Test space permissions"
  role_mapping_name = "Test_MultiSpace_Mapping"
  group_name        = "Test.MultiSpace"
  index_rules = [{
    names          = ["test-*"]
    privileges     = ["read", "view_index_metadata"]
    granted_fields = []
    denied_fields  = []
    document_query = ""
  }]
}

run "legacy_base_permissions" {
  command = plan

  variables {
    space_id    = "security"
    kibana_base = ["read"]
  }

  assert {
    condition = (
      length(elasticstack_kibana_security_role.this.kibana) == 1 &&
      contains(one(elasticstack_kibana_security_role.this.kibana).spaces, "security") &&
      contains(one(elasticstack_kibana_security_role.this.kibana).base, "read")
    )
    error_message = "Existing single-space base permissions must be preserved."
  }
}

run "legacy_feature_permissions" {
  command = plan

  variables {
    space_id        = "security"
    kibana_features = { discover = ["read"] }
  }

  assert {
    condition = (
      length(elasticstack_kibana_security_role.this.kibana) == 1 &&
      contains(one(elasticstack_kibana_security_role.this.kibana).spaces, "security") &&
      one(one(elasticstack_kibana_security_role.this.kibana).feature).name == "discover" &&
      contains(one(one(elasticstack_kibana_security_role.this.kibana).feature).privileges, "read")
    )
    error_message = "Existing single-space feature permissions must be preserved."
  }
}

run "different_permissions_per_space" {
  command = plan

  variables {
    kibana_spaces = [
      { spaces = ["security"], base = ["read"] },
      { spaces = ["observability"], features = { discover = ["all"] } }
    ]
  }

  assert {
    condition = (
      length(elasticstack_kibana_security_role.this.kibana) == 2 &&
      alltrue([
        for permission in elasticstack_kibana_security_role.this.kibana :
        contains(permission.spaces, "security") ? contains(permission.base, "read") : (
          contains(permission.spaces, "observability") &&
          one(permission.feature).name == "discover" &&
          contains(one(permission.feature).privileges, "all")
        )
      ])
    )
    error_message = "Each space must retain its own base or feature permissions."
  }

  assert {
    condition     = contains(elasticstack_elasticsearch_security_role_mapping.this.roles, var.role_name)
    error_message = "The group must still map to the single multi-space role."
  }
}

run "shared_permissions_across_spaces" {
  command = plan

  variables {
    kibana_spaces = [{ spaces = ["security", "observability"], base = ["read"] }]
  }

  assert {
    condition = (
      length(elasticstack_kibana_security_role.this.kibana) == 1 &&
      length(one(elasticstack_kibana_security_role.this.kibana).spaces) == 2 &&
      contains(one(elasticstack_kibana_security_role.this.kibana).spaces, "security") &&
      contains(one(elasticstack_kibana_security_role.this.kibana).spaces, "observability")
    )
    error_message = "One permission entry must support multiple spaces."
  }
}

run "reject_both_space_inputs" {
  command = plan

  variables {
    space_id      = "security"
    kibana_spaces = [{ spaces = ["observability"], base = ["read"] }]
  }

  expect_failures = [var.space_id]
}

run "reject_mixed_permission_inputs" {
  command = plan

  variables {
    kibana_base   = ["read"]
    kibana_spaces = [{ spaces = ["security"], base = ["read"] }]
  }

  expect_failures = [var.kibana_features]
}

run "reject_base_and_features_together" {
  command = plan

  variables {
    kibana_spaces = [{
      spaces   = ["security"]
      base     = ["read"]
      features = { discover = ["all"] }
    }]
  }

  expect_failures = [var.kibana_spaces]
}

run "reject_missing_permissions" {
  command = plan

  variables {
    kibana_spaces = [{ spaces = ["security"] }]
  }

  expect_failures = [var.kibana_spaces]
}

run "reject_empty_spaces" {
  command = plan

  variables {
    kibana_spaces = [{ spaces = [], base = ["read"] }]
  }

  expect_failures = [var.kibana_spaces]
}