# ============================================
# CloudWatch Alarms — automated watchdogs
# ============================================
# Each alarm watches a single metric. When the metric crosses
# a threshold for a set number of periods, the alarm transitions
# from OK → ALARM and notifies the SNS topic.

# --- CPU Alarm ---
# Fires when average CPU exceeds 80% for 2 consecutive 5-minute periods.
# Why 2 periods? A single spike might be a deploy or a burst.
# Sustained high CPU means the container is actually struggling.
resource "aws_cloudwatch_metric_alarm" "cpu_high" {
  alarm_name          = "${var.app_name}-cpu-high"
  alarm_description   = "ECS CPU utilization above ${var.cpu_threshold}%"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/ECS"
  period              = 300 # 5 minutes
  statistic           = "Average"
  threshold           = var.cpu_threshold

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.ecs_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
  ok_actions    = [aws_sns_topic.alerts.arn]
}

# --- Memory Alarm ---
# Same logic as CPU. High memory often means a memory leak
# or the container needs more resources (bump task definition memory).
resource "aws_cloudwatch_metric_alarm" "memory_high" {
  alarm_name          = "${var.app_name}-memory-high"
  alarm_description   = "ECS memory utilization above ${var.memory_threshold}%"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "MemoryUtilization"
  namespace           = "AWS/ECS"
  period              = 300
  statistic           = "Average"
  threshold           = var.memory_threshold

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.ecs_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
  ok_actions    = [aws_sns_topic.alerts.arn]
}

# --- Service Down Alarm ---
# Fires when running task count drops below 1.
# This means your container crashed and ECS hasn't restarted it yet.
# This is the most critical alarm — your app is DOWN.
resource "aws_cloudwatch_metric_alarm" "service_down" {
  alarm_name          = "${var.app_name}-service-down"
  alarm_description   = "ECS running task count is 0 — service is down"
  comparison_operator = "LessThanThreshold"
  evaluation_periods  = 1
  metric_name         = "RunningTaskCount"
  namespace           = "ECS/ContainerInsights"
  period              = 60 # Check every minute
  statistic           = "Average"
  threshold           = 1

  dimensions = {
    ClusterName = var.ecs_cluster_name
    ServiceName = var.ecs_service_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
  ok_actions    = [aws_sns_topic.alerts.arn]
}

# --- Application Error Alarm ---
# Watches the custom metric created by the log metric filter (see logs.tf).
# Fires when more than 5 errors appear in a 5-minute window.
# This catches application-level bugs, not just infrastructure issues.
resource "aws_cloudwatch_metric_alarm" "error_spike" {
  alarm_name          = "${var.app_name}-error-spike"
  alarm_description   = "Application error count exceeded 5 in 5 minutes"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "ErrorCount"
  namespace           = "Custom/Application"
  period              = 300
  statistic           = "Sum"
  threshold           = 5

  alarm_actions = [aws_sns_topic.alerts.arn]
  ok_actions    = [aws_sns_topic.alerts.arn]
}
