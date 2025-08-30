# Core project variables
variable "project_name" {
  description = "Name of the project"
  type        = string
  validation {
    condition     = length(var.project_name) > 0
    error_message = "Project name cannot be empty."
  }
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

# Kinesis stream configuration
variable "transaction_stream_shards" {
  description = "Number of shards for transaction stream"
  type        = number
  default     = 2
  validation {
    condition     = var.transaction_stream_shards > 0
    error_message = "Transaction stream shards must be greater than 0."
  }
}

variable "market_data_stream_shards" {
  description = "Number of shards for market data stream"
  type        = number
  default     = 1
  validation {
    condition     = var.market_data_stream_shards > 0
    error_message = "Market data stream shards must be greater than 0."
  }
}

variable "user_activity_stream_shards" {
  description = "Number of shards for user activity stream"
  type        = number
  default     = 1
  validation {
    condition     = var.user_activity_stream_shards > 0
    error_message = "User activity stream shards must be greater than 0."
  }
}

# Monitoring configuration
variable "alert_emails" {
  description = "List of email addresses for monitoring alerts"
  type        = list(string)
  validation {
    condition     = length(var.alert_emails) > 0
    error_message = "At least one alert email must be provided."
  }
}

# Optional Lambda configuration
variable "lambda_timeout" {
  description = "Lambda function timeout in seconds"
  type        = number
  default     = 300
  validation {
    condition     = var.lambda_timeout >= 1 && var.lambda_timeout <= 900
    error_message = "Lambda timeout must be between 1 and 900 seconds."
  }
}

variable "lambda_memory_size" {
  description = "Lambda function memory size in MB"
  type        = number
  default     = 128
  validation {
    condition     = var.lambda_memory_size >= 128 && var.lambda_memory_size <= 10240
    error_message = "Lambda memory size must be between 128 and 10240 MB."
  }
}

# Tags
variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}