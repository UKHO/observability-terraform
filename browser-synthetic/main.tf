terraform {
  required_providers {
    elasticstack = {
      source  = "elastic/elasticstack"
      version = ">= 0.15.0"
    }
  }
}

locals {
  inline_script = var.playwright_script != null ? var.playwright_script : (
    "step('Go to ${var.url}', async () => { await page.goto('${var.url}'); await page.getByText('${var.assert_text}').first().waitFor(); });"
  )
}

resource "elasticstack_kibana_synthetics_monitor" "singlepage" {
  name              = var.name
  enabled           = var.enabled
  space_id          = var.space_id
  namespace         = var.namespace
  schedule          = var.schedule
  locations         = var.locations
  private_locations = var.private_locations
  service_name      = var.service_name
  tags              = var.tags

  retest_on_failure = var.retest_on_failure

  alert = {
    status = {
      enabled = var.alert_status
    }
  }
  browser = {
    inline_script = local.inline_script
    screenshots   = var.screenshot_on
  }
}
