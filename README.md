# Observability Terraform Modules V1

Reusable Terraform modules for Elastic Observability, extracted from the observability-monitors repository.

Terraform 1.9 or later is required.

This repository contains 12 modules in the repository root and a generic configuration that demonstrates how to use all of them under [`examples/all-modules`](examples/all-modules). Per-module example blocks are under [`example-service/serviceName`](example-service/serviceName), with one `.tf` file per module. They use illustrative names and placeholder values; replace them for your Elastic environment.

## Modules

- `alerts`
- `apm-availability-slo`
- `apm-latency-slo`
- `browser-synthetic`
- `custom-query-slo`
- `httpping-synthetic`
- `icmpping-synthetic`
- `kibana-dataview`
- `kibana-default-dataview`
- `kibana-role-mappings`
- `kibana-space`
- `webhook-connector`

## Use A Module

Pin consumers to the V1 release tag and select a module subdirectory:

```hcl
module "http_check" {
	source = "git::https://github.com/UKHO/observability-terraform.git//httpping-synthetic?ref=v1.0.0"

	# Set the module's required inputs here.
}
```

The `v1.0.0` tag is the intended V1 release reference. Publish that tag after this repository change is committed.

## Generic Example

See [`examples/all-modules`](examples/all-modules) for all module inputs, provider setup, and output wiring. Start by copying the sample variable file and replacing its `example.invalid` endpoints and placeholder credentials with values for a non-production Elastic environment. Never commit real credentials or Terraform state files.

```powershell
Copy-Item examples/all-modules/terraform.tfvars.example examples/all-modules/terraform.tfvars
terraform -chdir=examples/all-modules init
terraform -chdir=examples/all-modules validate
```

Do not run `apply` against a production environment using the example configuration.

## Per-Module Examples

The [`example-service/serviceName`](example-service/serviceName) directory contains one example file for each module. These are module blocks, not independent Terraform root configurations. Copy the block you need into a root configuration with the Elastic Stack provider configured. If Terraform is run from `example-service/serviceName`, it will load all 12 `.tf` files together.

See [`example-service/serviceName/README.md`](example-service/serviceName/README.md) for the file list and usage notes. The `alerts` example requires an existing SLO ID, and `kibana-default-dataview` requires an existing data view ID.
