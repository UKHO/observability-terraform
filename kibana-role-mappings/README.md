# Kibana Role Mappings

Creates one Elastic security role and maps an external identity group to it.

## Multiple Spaces

Use `kibana_spaces` to grant a role access to multiple spaces. Each entry can
target one or more space IDs and must specify either `base` or `features`.

```hcl
module "multi_space_role" {
  source = "../../tf-modules/kibana-role-mappings"

  role_name         = "Security_Engineer"
  role_description  = "Security and Observability access"
  role_mapping_name = "SAML_KibanaSecurityEngineer"
  group_name        = "Kibana.SecurityEngineer"

  kibana_spaces = [
    {
      spaces = ["security"]
      base   = ["all"]
    },
    {
      spaces   = ["observability"]
      features = { discover = ["read"] }
    }
  ]

  index_rules = [{
    names          = ["*security*", "logs-*"]
    privileges     = ["read", "view_index_metadata"]
    granted_fields = []
    denied_fields  = []
    document_query = ""
  }]
}
```

Replace the example space IDs and index patterns with your actual values.
For identical permissions in multiple spaces, put their IDs in the same
`spaces` list. For different permissions, use separate entries. Avoid overlapping
space entries unless you intend their permissions to accumulate.

Do not set `space_id`, `kibana_base`, or `kibana_features` alongside
`kibana_spaces`. Existing calls using `space_id` and either `kibana_base` or
`kibana_features` remain supported without changes.

Every user assigned this role receives all its space permissions. Use separate
roles and group mappings when different groups need different space access.
Elasticsearch index permissions apply to the role as a whole, not to individual
Kibana spaces. Spaces do not isolate underlying index data.

## Tests

From the repository root, run:

```powershell
terraform -chdir=tf-modules/kibana-role-mappings init -backend=false
terraform -chdir=tf-modules/kibana-role-mappings test
```

Tests use a mocked provider and do not connect to an Elastic cluster.