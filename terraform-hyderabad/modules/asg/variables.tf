
variable "ami_id" {
  description = "Official Ubuntu 24.04 AMI ID"
  type        = string
}

variable "app_security_group_id" {
  description = "Existing application security group"
  type        = string
}

variable "iam_instance_profile_name" {
  description = "IAM instance profile name for Auto Scaling instances"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "aws_account_id" {
  description = "AWS account ID"
  type        = string
}

variable "backend_image" {
  description = "Backend ECR image URI"
  type        = string
}

variable "frontend_image" {
  description = "Frontend ECR image URI"
  type        = string
}

variable "backend_port" {
  description = "Backend container port"
  type        = number
  default     = 8000
}

variable "frontend_port" {
  description = "Frontend container port"
  type        = number
  default     = 80
}

variable "subnet_ids" {
  description = "Public subnet IDs for Auto Scaling"
  type        = list(string)
}

variable "frontend_target_group_arn" {
  description = "ALB frontend target group ARN"
  type        = string
}

variable "backend_target_group_arn" {
  description = "ALB backend target group ARN"
  type        = string
}


