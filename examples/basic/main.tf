# Example: nightly cleanup job at 06:00 UTC

module "nightly_cleanup" {
  source = "../../"

  function_name       = "nightly-cleanup"
  package_path        = "${path.module}/build/cleanup.zip"
  handler             = "app.handler"
  runtime             = "python3.12"
  schedule_expression = "cron(0 6 * * ? *)"
  timeout             = 120
  log_retention_days  = 14

  environment = {
    LOG_LEVEL = "INFO"
  }

  tags = {
    Project   = "ops-automation"
    ManagedBy = "terraform"
  }
}
