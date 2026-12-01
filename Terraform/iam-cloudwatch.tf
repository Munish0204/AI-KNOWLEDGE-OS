resource "aws_iam_role_policy" "cloudwatch_metrics_publish" {
  name = "AIKnowledgeOS-CloudWatch-Metrics-Publish"
  role = "Terraform-EC2-SSM-Role"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "cloudwatch:PutMetricData"
        ]
        Resource = "*"
        Condition = {
          StringEquals = {
            "cloudwatch:namespace" = "AIKnowledgeOS/Memory"
          }
        }
      }
    ]
  })
}