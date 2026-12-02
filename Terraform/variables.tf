variable "ami_id" {
  description = "Ubuntu AMI ID for Mumbai region"
  type        = string
  default     = "ami-0307c6c34fef17219"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1"
}

variable "old_vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "old_public_subnet_ids" {
  description = "Existing public subnet IDs"
  type        = list(string)
}

variable "image_tag" {
  description = "Docker image tag in ECR"
  type        = string
  default     = "compose-test-20261130"
}