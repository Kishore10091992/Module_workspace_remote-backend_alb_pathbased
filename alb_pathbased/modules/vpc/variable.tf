variable "vpc_cidr" {
 description = "vpc cidr block"
 type = string
}

variable "vpc_tag" {
 description = "tag for vpc"
 type = string
}

variable "app-1_sub_cidr" {
 description = "app 1 subnet cidr"
 type = string
}

variable "app-2_sub_cidr" {
 description = "app 2 subnet cidr"
 type = string
}

variable "app-1_zone"{
 description= "app 1 availability zone"
 type = string
}

variable "app-2_zone" {
 description = "app 2 availability zone"
 type = string
}

variable "app-1_sub_tag" {
 description = "app 1 subnet tag"
 type = string
}

variable "app-2_sub_tag" {
 description = "app 2 subnet tag"
 type = string
}

variable "igw_tag" {
 description = "internet gateway tag"
 type = string
}

variable "route_cidr" {
 description = "cidr for route-table route"
 type = string
}

variable "rt_tag" {
 description = "tag for route-table"
 type = string
}

variable "app-1_eip_tag" {
 description = "tag for app 1 eip"
 type = string
}

variable "app-2_eip_tag" {
 description = "tag for app 2 eip"
 type = string
}

variable "main_sg_id" {
 description = "security group id"
 type = string
}
