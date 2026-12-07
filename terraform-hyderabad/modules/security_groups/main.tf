
resource "aws_security_group" "alb" {
  name        = "AI-KNOWLEDGE-OS-Hyderabad-ALB-SG"
  description = "Hyderabad security group for AI Knowledge OS Load Balancer"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP from internet"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "AI-KNOWLEDGE-OS-Hyderabad-ALB-SG"
  }
}

resource "aws_security_group" "app" {
  name        = "AI-KNOWLEDGE-OS-Hyderabad-APP-SG"
  description = "Hyderabad application security group"
  vpc_id      = var.vpc_id

  ingress {
    description     = "Frontend HTTP from ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  ingress {
    description     = "Backend HTTP from ALB"
    from_port       = 8000
    to_port         = 8000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    description = "Allow outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "AI-KNOWLEDGE-OS-Hyderabad-APP-SG"
  }
}
