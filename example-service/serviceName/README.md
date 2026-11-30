# serviceName Examples

This directory contains one Terraform example file for each module. Replace `serviceName`, placeholder URLs, and placeholder resource IDs with values for your Elastic environment.

These files are module examples, not a complete Terraform root configuration. Add the example block you need to a Terraform configuration that declares the Elastic Stack provider and configures its credentials. Terraform loads every `.tf` file in a directory together, so using this directory as a root module will include all 12 module examples.

The examples use the default Kibana space. The `alerts.tf` example requires an existing SLO ID, and `kibana-default-dataview.tf` requires an existing data view ID. Review all values before applying; these modules can create or modify Elastic resources. Never commit real credentials or Terraform state.

## Module Files

- [alerts.tf](alerts.tf)
- [apm-availability-slo.tf](apm-availability-slo.tf)
- [apm-latency-slo.tf](apm-latency-slo.tf)
- [browser-synthetic.tf](browser-synthetic.tf)
- [custom-query-slo.tf](custom-query-slo.tf)
- [httpping-synthetic.tf](httpping-synthetic.tf)
- [icmpping-synthetic.tf](icmpping-synthetic.tf)
- [kibana-dataview.tf](kibana-dataview.tf)
- [kibana-default-dataview.tf](kibana-default-dataview.tf)
- [kibana-role-mappings.tf](kibana-role-mappings.tf)
- [kibana-space.tf](kibana-space.tf)
- [webhook-connector.tf](webhook-connector.tf)