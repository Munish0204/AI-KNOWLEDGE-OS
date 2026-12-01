
# SNS topic for memory alerts
resource "aws_sns_topic" "memory_alerts" {
  name = "AI-KNOWLEDGE-OS-Memory-Alerts"
}

# Email subscription
resource "aws_sns_topic_subscription" "memory_email" {
  topic_arn = aws_sns_topic.memory_alerts.arn
  protocol  = "email"
  endpoint  = "munishwaran933@gmail.com"
}

# CloudWatch memory utilization alarm
resource "aws_cloudwatch_metric_alarm" "memory_80_percent" {
  alarm_name          = "AI-KNOWLEDGE-OS-Memory-80-Percent"
  alarm_description   = "Triggers when AI Knowledge OS EC2 memory utilization reaches 80 percent."
  comparison_operator = "GreaterThanOrEqualToThreshold"

  namespace   = "AIKnowledgeOS/Memory"
  metric_name = "MemoryUtilization"
  statistic   = "Maximum"

  period              = 60
  evaluation_periods  = 1
  datapoints_to_alarm = 1
  threshold           = 80

  dimensions = {
    Environment = "AI-KNOWLEDGE-OS"
  }

  treat_missing_data = "notBreaching"

  alarm_actions = [
    aws_sns_topic.memory_alerts.arn
  ]
}
