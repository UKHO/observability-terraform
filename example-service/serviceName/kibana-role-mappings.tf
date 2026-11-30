module "example_role_mapping" {
  source = "../../kibana-role-mappings"

  role_name         = "serviceName-read-role"
  role_description  = "Example read-only role for serviceName"
  role_mapping_name = "serviceName-read-mapping"
  group_name        = "serviceName-identity-group"
  space_id          = "default"
  index_names       = ["example-index-*"]
  index_privileges  = ["read"]
  kibana_base       = ["read"]
}