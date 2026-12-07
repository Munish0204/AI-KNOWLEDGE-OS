
# 1. Hyderabad EC2 IAM Role
resource "aws_iam_role" "hyderabad_ec2" {
  name = "AIKnowledgeOS-Hyderabad-EC2-Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

# 2. Hyderabad EC2 Instance Profile
resource "aws_iam_instance_profile" "hyderabad_ec2" {
  name = "AIKnowledgeOS-Hyderabad-EC2-Profile"
  role = aws_iam_role.hyderabad_ec2.name
}

# 3. Hyderabad ECR Pull Policy
resource "aws_iam_role_policy" "hyderabad_ecr_pull" {
  name = "AIKnowledgeOS-Hyderabad-ECR-Pull"
  role = aws_iam_role.hyderabad_ec2.id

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

# 4. Hyderabad SSM Parameter Access
resource "aws_iam_role_policy" "hyderabad_ssm_parameter" {
  name = "AIKnowledgeOS-Hyderabad-SSM-Parameter-Access"
  role = aws_iam_role.hyderabad_ec2.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "ssm:GetParameter",
        "ssm:GetParameters"
      ]
      Resource = [
        "arn:aws:ssm:ap-south-2:882638355979:parameter/ai-knowledge-os/JWT_SECRET",
        "arn:aws:ssm:ap-south-2:882638355979:parameter/ai-knowledge-os/MONGO_URI"
      ]
    }]
  })
}

# 5. Hyderabad SSM Management
resource "aws_iam_role_policy" "hyderabad_ssm_management" {
  name = "AIKnowledgeOS-Hyderabad-SSM-Management"
  role = aws_iam_role.hyderabad_ec2.id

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

# 6. Hyderabad CloudWatch Metrics Policy
resource "aws_iam_role_policy" "hyderabad_cloudwatch_metrics" {
  name = "AIKnowledgeOS-Hyderabad-CloudWatch-Metrics"
  role = aws_iam_role.hyderabad_ec2.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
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
    }]
  })
}


