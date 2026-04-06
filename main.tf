module "vpc" {
  source      = "./modules/vpc"
  environment = var.environment
}

module "sg" {
  source      = "./modules/sg"
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
}

module "ec2" {
  source      = "./modules/ec2"
  environment = var.environment
  sg_id       = module.sg.sg_id
}

module "s3" {
  source      = "./modules/s3"
  environment = var.environment
}

module "rds" {
  source      = "./modules/rds"
  environment = var.environment
}