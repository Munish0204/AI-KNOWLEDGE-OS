
# AI Knowledge OS Developer IAM User
resource "aws_iam_user" "developer" {
  name = "AI-KNOWLEDGE-OS-Developer"
  path = "/ai-knowledge-os/"

  tags = {
    Project     = "AI-KNOWLEDGE-OS"
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}
