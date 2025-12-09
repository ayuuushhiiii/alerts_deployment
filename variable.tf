variable "aws_region" {
  type        = string
  default     = "us-east-1"
}

variable "sns_topic_name" {
  type        = string
  description = "Name of SNS topic for alerts"
}

variable "email_subscribers" {
  type        = list(string)
  description = "List of emails to subscribe to SNS"
}

variable "environment" {
  type        = string
  default     = "prod"
}
