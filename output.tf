output "sns_topic_arn" {
  description = "SNS Topic ARN created"
  value       = module.sns.sns_topic_arn
}

output "eventbridge_rule" {
  description = "EventBridge rule name"
  value       = module.eventbridge.event_rule_name
}
