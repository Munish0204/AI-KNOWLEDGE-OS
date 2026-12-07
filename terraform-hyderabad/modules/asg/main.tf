resource "aws_launch_template" "this" {
  name          = "AI-KNOWLEDGE-OS-Task7-Docker-Template"
  image_id      = var.ami_id
  instance_type = "t3.micro"

  iam_instance_profile {
    name = var.iam_instance_profile_name
  }

  # Assign public IP and security group
  network_interfaces {
    device_index                = 0
    associate_public_ip_address = true
    delete_on_termination       = true
    security_groups             = [var.app_security_group_id]
  }

  # Install Docker and deploy application automatically
  user_data = base64encode(templatefile("${path.module}/user_data.sh", {
    aws_region            = var.aws_region
    aws_account_id        = var.aws_account_id
    backend_image         = var.backend_image
    frontend_image        = var.frontend_image
    backend_port          = var.backend_port
    frontend_port         = var.frontend_port
    memory_monitor_script = file("${path.module}/memory-monitor.sh")
  }))

  tag_specifications {
    resource_type = "instance"

    tags = {
      Name = "AI-KNOWLEDGE-OS-Task7-ASG"
    }
  }

  tag_specifications {
    resource_type = "volume"

    tags = {
      Name = "AI-KNOWLEDGE-OS-Task7-ASG-Volume"
    }
  }
}


resource "aws_autoscaling_group" "this" {
  name                = "AI-KNOWLEDGE-OS-Task7-ASG"
  min_size            = 1
  desired_capacity    = 1
  max_size            = 2
  vpc_zone_identifier = var.subnet_ids

  target_group_arns = [
    var.frontend_target_group_arn,
    var.backend_target_group_arn
  ]

  health_check_type         = "ELB"
  health_check_grace_period = 300

  launch_template {
    id      = aws_launch_template.this.id
    version = aws_launch_template.this.latest_version
  }

  tag {
    key                 = "Name"
    value               = "AI-KNOWLEDGE-OS-Task7-ASG"
    propagate_at_launch = true
  }
}



resource "aws_autoscaling_policy" "cpu_target_tracking" {
  name                   = "AI-KNOWLEDGE-OS-CPU-50-Policy"
  autoscaling_group_name = aws_autoscaling_group.this.name
  policy_type            = "TargetTrackingScaling"

  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }

    target_value     = 50.0
    disable_scale_in = false
  }
}




output "autoscaling_group_name" {
  description = "Auto Scaling Group name"
  value       = aws_autoscaling_group.this.name
}