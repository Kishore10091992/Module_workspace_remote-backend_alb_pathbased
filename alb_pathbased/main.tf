terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source         = "./modules/vpc"
  vpc_cidr       = var.vpc_cidr
  vpc_tag        = var.vpc_tag
  app-1_sub_cidr = var.app-1_sub_cidr
  app-1_zone     = var.app-1_zone
  app-1_sub_tag  = var.app-1_sub_tag
  app-2_sub_cidr = var.app-2_sub_cidr
  app-2_zone     = var.app-2_zone
  app-2_sub_tag  = var.app-2_sub_tag
  igw_tag        = var.igw_tag
  route_cidr     = var.route_cidr
  rt_tag         = var.rt_tag
  main_sg_id     = module.security_group.main_sg_id
  app-1_eip_tag  = var.app-1_eip_tag
  app-2_eip_tag  = var.app-2_eip_tag
}

module "security_group" {
  source          = "./modules/security_group"
  vpc_id          = module.vpc.vpc_id
  from_port       = var.from_port
  to_port         = var.to_port
  protocol        = var.protocol
  sg_ingress_cidr = var.sg_cidr
  sg_egress_cidr  = var.sg_cidr
  main_sg_tag     = var.sg_tag
}

data "aws_ami" "app_ami" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*"]
  }
}

resource "tls_private_key" "generate_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "main_key" {
  key_name   = "main_keypair"
  public_key = tls_private_key.generate_key.public_key_openssh

  tags = {
    Name = "main_keypair"
  }
}

module "ec2_instance" {
  source         = "./modules/Ec2_instance"
  ami_id         = data.aws_ami.app_ami.id
  instance_type  = var.instance_type
  keypair        = aws_key_pair.main_key.key_name
  app-1_eni_id   = module.vpc.app-1_eni_id
  app-1_userdata = var.app-1_userdata
  app-1_tag      = "app-1"
  app-2_eni_id   = module.vpc.app-2_eni_id
  app-2_userdata = var.app-2_userdata
  app-2_tag      = "app-2"
}

module "load_balancer" {
  source             = "./modules/alb"
  internal           = var.lb_internal
  load_balancer_type = var.lb_type
  app-1_sub_id       = module.vpc.app-1_sub_id
  app-2_sub_id       = module.vpc.app-2_sub_id
  main_sg_id         = module.security_group.main_sg_id
  lb_tag             = "main_alb"
  vpc_id             = module.vpc.vpc_id
  app-1_tg_tag       = "app-1_tg"
  app-2_tg_tag       = "app-2_tg"
  app-1_id           = module.ec2_instance.app-1_id
  app-2_id           = module.ec2_instance.app-2_id
}
