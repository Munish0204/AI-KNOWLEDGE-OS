# AI Knowledge OS Developer IAM Policy
resource "aws_iam_policy" "developer" {
  name        = "AI-KNOWLEDGE-OS-Developer-Policy"
  path        = "/ai-knowledge-os/"
  description = "Limited AWS permissions for AI Knowledge OS developers"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "ViewEC2Resources"
        Effect = "Allow"

        Action = [
          "ec2:DescribeInstances",
          "ec2:DescribeInstanceStatus",
          "ec2:DescribeSecurityGroups",
          "ec2:DescribeVpcs",
          "ec2:DescribeSubnets"
        ]

        Resource = "*"
      },
      {
        Sid    = "ViewECRRepositories"
        Effect = "Allow"

        Action = [
          "ecr:DescribeRepositories",
          "ecr:ListImages",
          "ecr:DescribeImages",
          "ecr:GetAuthorizationToken"
        ]

        Resource = "*"
      },
      {
        Sid    = "ViewCloudWatch"
        Effect = "Allow"

        Action = [
          "cloudwatch:DescribeAlarms",
          "cloudwatch:GetMetricData",
          "cloudwatch:ListMetrics",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams",
          "logs:GetLogEvents"
        ]

        Resource = "*"
      }
    ]
  })

  tags = {
    Project   = "AI-KNOWLEDGE-OS"
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_group_policy_attachment" "developer" {
  group      = aws_iam_group.developers.name
  policy_arn = aws_iam_policy.developer.arn
}