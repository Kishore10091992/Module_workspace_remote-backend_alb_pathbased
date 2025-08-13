resource "aws_vpc" "main_vpc" {
 cidr_block = var.vpc_cidr

 tags = {
  Name = var.vpc_tag
 }
}

resource "aws_subnet" "app-1_subnet" {
 vpc_id = aws_vpc.main_vpc.id
 cidr_block = var.app-1_sub_cidr
 availability_zone = var.app-1_zone

 tags = {
  Name = var.app-1_sub_tag
 }
}

resource "aws_subnet" "app-2_subnet" {
 vpc_id = aws_vpc.main_vpc.id
 cidr_block = var.app-2_sub_cidr
 availability_zone = var.app-2_zone

 tags = {
  Name = var.app-2_sub_tag
 }
}

resource "aws_internet_gateway" "main_IGW" {
 vpc_id = aws_vpc.main_vpc.id

 tags = {
  Name = var.igw_tag
 }
}

resource "aws_route_table" "main_rt" {
 vpc_id = aws_vpc.main_vpc.id

 route {
  cidr_block = var.route_cidr
  gateway_id = aws_internet_gateway.main_IGW.id
 }

 tags = {
  Name = var.rt_tag
 }
}

resource "aws_route_table_association" "app-1_rt_ass" {
 route_table_id = aws_route_table.main_rt.id
 subnet_id = aws_subnet.app-1_subnet.id
}

resource "aws_route_table_association" "app-2_rt_ass" {
 route_table_id = aws_route_table.main_rt.id
 subnet_id = aws_subnet.app-2_subnet.id
}

resource "aws_network_interface" "app-1_eni" {
 subnet_id = aws_subnet.app-1_subnet.id
 security_groups = [var.main_sg_id]
}

resource "aws_network_interface" "app-2_eni" {
 subnet_id = aws_subnet.app-2_subnet.id
 security_groups = [var.main_sg_id]
}

resource "aws_eip" "app-1_eip" {
 domain = "vpc"
 network_interface = aws_network_interface.app-1_eni.id

 tags = {
  Name = var.app-1_eip_tag
 }
}

resource "aws_eip" "app-2_eip" {
 domain = "vpc"
 network_interface = aws_network_interface.app-2_eni.id

 tags = {
  Name = var.app-2_eip_tag
 }
}
