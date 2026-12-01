variable "alb_security_group_id" {
  description = "Security group ID for the Application Load Balancer"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the Application Load Balancer"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID for target groups"
  type        = string
}

variable "frontend_instance_ids" {
  description = "EC2 instance IDs for the frontend target group"
  type        = list(string)
}

variable "backend_instance_ids" {
  description = "EC2 instance IDs for the backend target group"
  type        = list(string)
}