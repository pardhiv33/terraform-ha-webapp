module "vpc" {
  source = "../../modules/vpc"

  vpc_cidr           = var.vpc_cidr
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  availability_zones = var.availability_zones
}
module "launch_template" {
  source = "../../modules/launch-template"

  ami                = "ami-xxxx"
  instance_type      = "t2.micro"
  key_name           = "mykey"
  subnet_ids         = module.vpc.private_subnet_ids
  security_group_ids = []
}

module "autoscaling" {
  source = "../../modules/autoscaling"

  launch_template_id = module.launch_template.launch_template_id
  subnet_ids         = module.vpc.private_subnet_ids
  desired_capacity   = 2
  min_size           = 1
  max_size           = 3
}

module "alb" {
  source = "../../modules/alb"

  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  asg_name          = module.autoscaling.asg_name
}
module "rds" {
  source = "../../modules/rds"

  db_name     = var.db_name
  db_user     = var.db_user
  db_password = var.db_password

  subnet_ids = module.vpc.private_subnet_ids
  vpc_id     = module.vpc.vpc_id
}