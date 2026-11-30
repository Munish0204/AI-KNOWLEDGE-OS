module "ec2" {
  source = "./modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  instance_name = "Terraform-Learning-EC2"
}

module "ecr" {
  source = "./modules/ecr"
}