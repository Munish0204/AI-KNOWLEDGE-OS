
# 1. AI Knowledge OS - ECR Pull Policy
resource "aws_iam_role_policy" "ecr_pull" {
  name = "AIKnowledgeOS-ECR-Pull"
  role = "Terraform-EC2-SSM-Role"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect   = "Allow"
        Action   = "ecr:GetAuthorizationToken"
        Resource = "*"
      },
      {
        Effect = "Allow"

        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage"
        ]

        Resource = [
          "arn:aws:ecr:ap-south-2:882638355979:repository/ai-knowledge-backend",
          "arn:aws:ecr:ap-south-2:882638355979:repository/ai-knowledge-frontend"
        ]
      }
    ]
  })
}

# 2. AI Knowledge OS - SSM Parameter Access Policy
resource "aws_iam_role_policy" "ssm_parameter_access" {
  name = "AIKnowledgeOS-SSM-Parameter-Access"
  role = "Terraform-EC2-SSM-Role"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "ssm:DescribeParameters",
          "ssm:GetParameter",
          "ssm:GetParameters"
        ]

        Resource = "*"
      }
    ]
  })
}

# 3. Terraform EC2 - SSM Management Policy
resource "aws_iam_role_policy" "ssm_management" {
  name = "Terraform-EC2-SSM-Inline-Policy"
  role = "Terraform-EC2-SSM-Role"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "ssm:DescribeAssociation",
          "ssm:GetDeployablePatchSnapshotForInstance",
          "ssm:GetDocument",
          "ssm:DescribeDocument",
          "ssm:GetManifest",
          "ssm:GetParameter",
          "ssm:GetParameters",
          "ssm:ListAssociations",
          "ssm:ListInstanceAssociations",
          "ssm:PutInventory",
          "ssm:PutComplianceItems",
          "ssm:PutConfigurePackageResult",
          "ssm:UpdateAssociationStatus",
          "ssm:UpdateInstanceAssociationStatus",
          "ssm:UpdateInstanceInformation"
        ]

        Resource = "*"
      },
      {
        Effect = "Allow"

        Action = [
          "ssmmessages:CreateControlChannel",
          "ssmmessages:CreateDataChannel",
          "ssmmessages:OpenControlChannel",
          "ssmmessages:OpenDataChannel"
        ]

        Resource = "*"
      },
      {
        Effect = "Allow"

        Action = [
          "ec2messages:AcknowledgeMessage",
          "ec2messages:DeleteMessage",
          "ec2messages:FailMessage",
          "ec2messages:GetEndpoint",
          "ec2messages:GetMessages",
          "ec2messages:SendReply"
        ]

        Resource = "*"
      }
    ]
  })
}
