# ============================================
# CloudWatch Logs Metric Filter
# ============================================
# A metric filter scans every log line in a log group.
# When it finds a match (the word "ERROR"), it increments
# a custom CloudWatch metric. The error alarm (in alarms.tf)
# watches this metric and fires when errors spike.
#
# This bridges LOGS → METRICS → ALARMS → NOTIFICATIONS.
# Without this, errors would sit silently in log files.

resource "aws_cloudwatch_log_metric_filter" "error_filter" {
  name           = "${var.app_name}-error-filter"
  log_group_name = var.log_group_name
  pattern        = "ERROR"

  metric_transformation {
    name      = "ErrorCount"
    namespace = "Custom/Application"
    value     = "1"
  }
}
