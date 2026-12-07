
resource "aws_instance" "this" {
  ami           = "ami-0307c6c34fef17219"
  instance_type = "t3.micro"
  subnet_id     = var.subnet_id

  vpc_security_group_ids = [
    var.app_security_group_id
  ]

  associate_public_ip_address = true
  iam_instance_profile        = var.iam_instance_profile_name

  tags = {
    Name = "AI-KNOWLEDGE-OS-Server-2"
  }

  lifecycle {
    prevent_destroy = true
  }
}
