# ============================================
# SNS — notification channel
# ============================================
# SNS (Simple Notification Service) is like a mailing list.
# When an alarm fires, it publishes a message to this topic.
# Anyone subscribed (your email) gets notified instantly.

# The topic — a named channel that alarms publish to
resource "aws_sns_topic" "alerts" {
  name = "${var.app_name}-alerts"
}

# Subscribe your email to the topic
# After terraform apply, you'll get a confirmation email — you MUST click it
resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.alerts.arn
  protocol  = "email"
  endpoint  = var.alert_email
}
