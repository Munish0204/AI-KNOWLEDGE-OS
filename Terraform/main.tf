
module "ec2" {
  source = "./modules/ec2"

  ami_id                = var.ami_id
  instance_type         = var.instance_type
  instance_name         = "Terraform-Learning-EC2"
  app_security_group_id = module.security_groups.app_security_group_id
}

module "ecr" {
  source = "./modules/ecr"
}

module "ec2_second" {
  source = "./modules/ec2_second"

  app_security_group_id = module.security_groups.app_security_group_id
}

module "security_groups" {
  source = "./modules/security_groups"

  vpc_id = "vpc-0a97f92a152aa6c9c"
}


module "alb" {
  source = "./modules/alb"

  alb_security_group_id = module.security_groups.alb_security_group_id

  public_subnet_ids = [
    "subnet-0b499699c3c675b6e",
    "subnet-0bdda96c58271ef78"
  ]

  vpc_id = "vpc-0a97f92a152aa6c9c"

  frontend_instance_ids = [
    module.ec2.instance_id,
    module.ec2_second.instance_id
  ]

  backend_instance_ids = [
    module.ec2.instance_id,
    module.ec2_second.instance_id
  ]
}



# Task 7 - Auto Scaling Launch Template
module "asg" {
  source = "./modules/asg"

  ami_id                = data.aws_ami.ubuntu.id
  app_security_group_id = module.security_groups.app_security_group_id

  aws_region     = "ap-south-1"
  aws_account_id = data.aws_caller_identity.current.account_id

  backend_image  = "882638355979.dkr.ecr.ap-south-1.amazonaws.com/ai-knowledge-backend:compose-test-20261130"
  frontend_image = "882638355979.dkr.ecr.ap-south-1.amazonaws.com/ai-knowledge-frontend:compose-test-20261130"

  subnet_ids = [
    "subnet-0b499699c3c675b6e",
    "subnet-0bdda96c58271ef78"
  ]

  frontend_target_group_arn = module.alb.frontend_target_group_arn
  backend_target_group_arn  = module.alb.backend_target_group_arn
}