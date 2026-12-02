# Application Load Balancer
resource "aws_lb" "this" {
  name               = "ai-knowledge-os-alb"
  internal           = false
  load_balancer_type = "application"

  security_groups = [
    var.alb_security_group_id
  ]

  subnets = var.public_subnet_ids

  tags = {
    Name = "AI-KNOWLEDGE-OS-ALB"
  }
}

# Frontend Target Group
resource "aws_lb_target_group" "frontend" {
  name     = "ai-knowledge-frontend-tg"
  port     = 80
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "AI-KNOWLEDGE-OS-Frontend-TG"
  }
}

# Backend Target Group
resource "aws_lb_target_group" "backend" {
  name     = "ai-knowledge-backend-tg"
  port     = 8000
  protocol = "HTTP"
  vpc_id   = var.vpc_id

  health_check {
    path                = "/"
    protocol            = "HTTP"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = {
    Name = "AI-KNOWLEDGE-OS-Backend-TG"
  }
}


# Register both EC2 instances in Frontend Target Group
resource "aws_lb_target_group_attachment" "frontend" {
  for_each = {
    "i-0e5d8670ae3cb9469" = var.frontend_instance_ids[0]
    secondary             = var.frontend_instance_ids[1]
  }

  target_group_arn = aws_lb_target_group.frontend.arn
  target_id        = each.value
  port             = 80
}

# Register both EC2 instances in Backend Target Group
resource "aws_lb_target_group_attachment" "backend" {
  for_each = {
    "i-0e5d8670ae3cb9469" = var.backend_instance_ids[0]
    secondary             = var.backend_instance_ids[1]
  }

  target_group_arn = aws_lb_target_group.backend.arn
  target_id        = each.value
  port             = 8000
}

# HTTP Listener - Default route to Frontend
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.this.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.frontend.arn
  }
}

# Route API requests to Backend
resource "aws_lb_listener_rule" "backend_api" {
  listener_arn = aws_lb_listener.http.arn
  priority     = 10

  action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.backend.arn
  }

  condition {
    path_pattern {
      values = ["/api/*"]
    }
  }
}