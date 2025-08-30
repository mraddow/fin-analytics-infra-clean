# Project Information
output "project_name" {
  description = "Project name"
  value       = var.project_name
}

output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "aws_region" {
  description = "AWS region"
  value       = var.aws_region
}

# AWS Account Information
output "aws_account_id" {
  description = "AWS account ID"
  value       = data.aws_caller_identity.current.account_id
}

output "aws_caller_arn" {
  description = "AWS caller ARN"
  value       = data.aws_caller_identity.current.arn
  sensitive   = true
}

# S3 Bucket Outputs
output "raw_data_bucket_name" {
  description = "Name of the raw data S3 bucket"
  value       = module.s3.raw_data_bucket_name
}

output "raw_data_bucket_arn" {
  description = "ARN of the raw data S3 bucket"
  value       = module.s3.raw_data_bucket_arn
}

output "processed_data_bucket_name" {
  description = "Name of the processed data S3 bucket"
  value       = module.s3.processed_data_bucket_name
}

output "processed_data_bucket_arn" {
  description = "ARN of the processed data S3 bucket"
  value       = module.s3.processed_data_bucket_arn
}

output "failed_records_bucket_name" {
  description = "Name of the failed records S3 bucket"
  value       = module.s3.failed_records_bucket_name
}

# Kinesis Stream Outputs
output "transaction_stream_name" {
  description = "Name of the transaction Kinesis stream"
  value       = module.kinesis.transaction_stream_name
}

output "transaction_stream_arn" {
  description = "ARN of the transaction Kinesis stream"
  value       = module.kinesis.transaction_stream_arn
}

output "market_data_stream_name" {
  description = "Name of the market data Kinesis stream"
  value       = module.kinesis.market_data_stream_name
}

output "user_activity_stream_name" {
  description = "Name of the user activity Kinesis stream"
  value       = module.kinesis.user_activity_stream_name
}

# Firehose Outputs
output "transaction_firehose_name" {
  description = "Name of the transaction Firehose delivery stream"
  value       = module.kinesis.transaction_firehose_name
}

# Lambda Outputs
output "transaction_processor_name" {
  description = "Name of the transaction processor Lambda function"
  value       = module.lambda.transaction_processor_name
}

output "transaction_processor_arn" {
  description = "ARN of the transaction processor Lambda function"
  value       = module.lambda.transaction_processor_arn
}

# Dead Letter Queue
output "dlq_name" {
  description = "Name of the dead letter queue"
  value       = module.lambda.dlq_name
}

# Terraform Workspace
output "terraform_workspace" {
  description = "Terraform workspace being used"
  value       = terraform.workspace
}

# Data source for AWS account info
data "aws_caller_identity" "current" {}