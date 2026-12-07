variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-2"
}

variable "image_tag" {
  description = "Docker image tag in ECR"
  type        = string
  default     = "compose-test-20261130"
}