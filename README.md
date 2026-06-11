# terraform-aws-lambda-eventbridge

Terraform module for the most common ops-automation shape: a Lambda function invoked on an EventBridge schedule, with the security defaults handled.

I use this pattern constantly for scheduled jobs — alert digests, cleanup tasks, report generation — and kept rebuilding the same five resources. This module packages them once, correctly.

## What it creates

- Lambda function from a pre-built package
- IAM execution role scoped to **only this function's log group** (no `AWSLambdaBasicExecutionRole` wildcard)
- CloudWatch log group with explicit retention (no infinite-retention surprise bills)
- EventBridge rule + target + invoke permission

## Usage

```hcl
module "nightly_cleanup" {
  source = "github.com/r-t-chan/terraform-aws-lambda-eventbridge"

  function_name       = "nightly-cleanup"
  package_path        = "build/cleanup.zip"
  handler             = "app.handler"
  schedule_expression = "cron(0 6 * * ? *)"

  environment = {
    LOG_LEVEL = "INFO"
  }
}
```

Needs more permissions? Attach scoped policies to the role rather than widening the module:

```hcl
extra_policy_arns = [aws_iam_policy.read_one_ssm_param.arn]
```

## Design choices

- **Logs policy is resource-scoped.** The AWS-managed basic execution policy grants `logs:*` style access across the account; this module grants `CreateLogStream`/`PutLogEvents` on this function's log group only.
- **Log group is created explicitly** before the function, so retention is enforced from the first invocation instead of Lambda auto-creating a never-expiring group.
- **Package, don't build.** The module takes a path to a built `.zip`; build tooling stays in CI where it belongs.

## Inputs / outputs

See [`variables.tf`](variables.tf) and [`outputs.tf`](outputs.tf). A working example is in [`examples/basic`](examples/basic).
