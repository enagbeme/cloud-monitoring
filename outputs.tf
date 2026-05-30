# ============================================
# Outputs — key values after terraform apply
# ============================================

output "sns_topic_arn" {
  description = "ARN of the SNS alert topic"
  value       = aws_sns_topic.alerts.arn
}

output "dashboard_url" {
  description = "Direct link to the CloudWatch dashboard"
  value       = "https://${var.aws_region}.console.aws.amazon.com/cloudwatch/home?region=${var.aws_region}#dashboards:name=${var.app_name}-dashboard"
}

output "alarms_created" {
  description = "List of all alarms created"
  value = [
    aws_cloudwatch_metric_alarm.cpu_high.alarm_name,
    aws_cloudwatch_metric_alarm.memory_high.alarm_name,
    aws_cloudwatch_metric_alarm.service_down.alarm_name,
    aws_cloudwatch_metric_alarm.error_spike.alarm_name,
  ]
}
