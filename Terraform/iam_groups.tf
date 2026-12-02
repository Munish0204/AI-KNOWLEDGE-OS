
resource "aws_iam_group" "developers" {
  name = "AI-KNOWLEDGE-OS-Developers"
  path = "/ai-knowledge-os/"
}


resource "aws_iam_user_group_membership" "developer" {
  user = aws_iam_user.developer.name

  groups = [
    aws_iam_group.developers.name
  ]
}
