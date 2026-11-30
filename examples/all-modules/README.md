# All Modules Example

This example references every module in the repository using local paths and generic placeholder values. It includes no real service identifiers or credentials.

Copy `terraform.tfvars.example` to `terraform.tfvars`, then set endpoints and API keys for a non-production Elastic environment. Keep real credentials and Terraform state out of version control. The configuration is illustrative and will create Elastic resources if applied.

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
terraform init
terraform validate
```