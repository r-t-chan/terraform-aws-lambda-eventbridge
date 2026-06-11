variable "function_name" {
  description = "Name of the Lambda function; also prefixes the role, log group, and rule"
  type        = string
}

variable "package_path" {
  description = "Path to the pre-built deployment package (.zip)"
  type        = string
}

variable "handler" {
  description = "Function entrypoint, e.g. app.handler"
  type        = string
}

variable "runtime" {
  description = "Lambda runtime identifier"
  type        = string
  default     = "python3.12"
}

variable "schedule_expression" {
  description = "EventBridge schedule, e.g. rate(1 hour) or cron(0 6 * * ? *)"
  type        = string
}

variable "schedule_enabled" {
  description = "Whether the schedule rule is enabled"
  type        = bool
  default     = true
}

variable "timeout" {
  description = "Function timeout in seconds"
  type        = number
  default     = 60
}

variable "memory_size" {
  description = "Function memory in MB"
  type        = number
  default     = 128
}

variable "environment" {
  description = "Environment variables for the function"
  type        = map(string)
  default     = {}
}

variable "extra_policy_arns" {
  description = "Additional IAM policy ARNs to attach to the execution role"
  type        = list(string)
  default     = []
}

variable "log_retention_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 30
}

variable "tags" {
  description = "Tags applied to all resources"
  type        = map(string)
  default     = {}
}
