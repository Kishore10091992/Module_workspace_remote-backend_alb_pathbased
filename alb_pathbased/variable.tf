variable "aws_region" {
  description = "region for aws"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "cidr for vpc"
  type        = string
  default     = "172.168.0.0/16"
}

variable "vpc_tag" {
  description = "tag for vpc"
  type        = string
  default     = "main_vpc"
}

variable "app-1_sub_cidr" {
  description = "cidr for app 1 subnet"
  type        = string
  default     = "172.168.0.0/24"
}

variable "app-2_sub_cidr" {
  description = "cidr for app 2 subnet"
  type        = string
  default     = "172.168.2.0/24"
}

variable "app-1_zone" {
  description = "app 1 hosted zone"
  type        = string
  default     = "us-east-1a"
}

variable "app-2_zone" {
  description = "app 2 hosted zone"
  type        = string
  default     = "us-east-1b"
}

variable "app-1_sub_tag" {
  description = "app 1 subnet tag"
  type        = string
  default     = "app-1_subnet"
}

variable "app-2_sub_tag" {
  description = "app 2 subnet tag"
  type        = string
  default     = "app-2_subnet"
}

variable "igw_tag" {
  description = "tag for internet gateway"
  type        = string
  default     = "main_IGW"
}

variable "route_cidr" {
  description = "cidr for routetable route"
  type        = string
  default     = "0.0.0.0/0"
}

variable "rt_tag" {
  description = "tag for route table"
  type        = string
  default     = "main_routetable"
}

variable "app-1_eip_tag" {
  description = "tag for app 1 eip"
  type        = string
  default     = "app-1_eip"
}

variable "app-2_eip_tag" {
  description = "tag for app 1 eip"
  type        = string
  default     = "app-2_eip"
}

variable "from_port" {
  description = "security group from port"
  type        = string
  default     = "0"
}

variable "sg_cidr" {
  description = "security group ingress and egree cidr"
  type        = string
  default     = "0.0.0.0/0"
}

variable "to_port" {
  description = "security group to port"
  type        = string
  default     = "0"
}

variable "protocol" {
  description = "security group input protocol"
  type        = string
  default     = "-1"
}

variable "sg_tag" {
  description = "tag for security group"
  type        = string
  default     = "main_sg"
}

variable "instance_type" {
  description = "ec2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "app-1_userdata" {
  description = "app 1 ec2 userdata"
  type        = string
  default     = <<-EOF
              #!/bin/bash
              yum update -y
              yum install-y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Welcome ro app-1<h1>" > /var/www/html/index.html
              EOF
}

variable "app-2_userdata" {
  description = "app 2 ec2 userdata"
  type        = string
  default     = <<-EOF
              #!/bin/bash
              yum update -y
              yum install-y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Welcome ro app-2<h1>" > /var/www/html/index.html
              EOF
}

variable "lb_internal" {
  description = "load balancer internal"
  type        = bool
  default     = "true"
}

variable "lb_type" {
  description = "load balancer type"
  type        = string
  default     = "application"
}
