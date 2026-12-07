variable "ami_id" {
  description = "Ubuntu AMI ID"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "instance_name" {
  description = "EC2 instance name"
  type        = string
}


variable "app_security_group_id" {
  description = "Application security group ID"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID for EC2 instance"
  type        = string
}

variable "iam_instance_profile_name" {
  description = "IAM instance profile name for the EC2 instance"
  type        = string
}