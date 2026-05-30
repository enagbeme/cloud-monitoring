# ============================================
# CloudWatch Dashboard — visual control panel
# ============================================
# A dashboard is a collection of widgets, each showing a graph
# of one or more CloudWatch metrics. This gives you a single
# screen to see the health of your ECS service.
#
# The dashboard body is JSON. Each widget specifies:
# - type: "metric" for graphs
# - x, y: position on the grid (24 columns wide)
# - width, height: size in grid units
# - properties: which metrics to plot, what region, title, etc.

resource "aws_cloudwatch_dashboard" "ecs_dashboard" {
  dashboard_name = "${var.app_name}-dashboard"

  dashboard_body = jsonencode({
    widgets = [
      # --- CPU Utilization Graph ---
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6
        properties = {
          title   = "CPU Utilization (%)"
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          metrics = [
            ["AWS/ECS", "CPUUtilization", "ClusterName", var.ecs_cluster_name, "ServiceName", var.ecs_service_name]
          ]
          annotations = {
            horizontal = [
              {
                label = "Alarm threshold"
                value = var.cpu_threshold
                color = "#e06060"
              }
            ]
          }
        }
      },
      # --- Memory Utilization Graph ---
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6
        properties = {
          title   = "Memory Utilization (%)"
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          metrics = [
            ["AWS/ECS", "MemoryUtilization", "ClusterName", var.ecs_cluster_name, "ServiceName", var.ecs_service_name]
          ]
          annotations = {
            horizontal = [
              {
                label = "Alarm threshold"
                value = var.memory_threshold
                color = "#e06060"
              }
            ]
          }
        }
      },
      # --- Running Task Count ---
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 12
        height = 6
        properties = {
          title   = "Running Tasks"
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          stat    = "Average"
          period  = 60
          metrics = [
            ["ECS/ContainerInsights", "RunningTaskCount", "ClusterName", var.ecs_cluster_name, "ServiceName", var.ecs_service_name]
          ]
        }
      },
      # --- Application Errors ---
      {
        type   = "metric"
        x      = 12
        y      = 6
        width  = 12
        height = 6
        properties = {
          title   = "Application Errors"
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          stat    = "Sum"
          period  = 300
          metrics = [
            ["Custom/Application", "ErrorCount"]
          ]
        }
      }
    ]
  })
}
