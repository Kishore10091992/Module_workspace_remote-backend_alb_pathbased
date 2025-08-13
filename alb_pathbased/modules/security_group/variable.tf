variable "vpc_id" {
 description = "vpc id"
 type = string
}

variable "from_port" {
 description = "security group from port"
 type = string
}

variable "to_port" {
 description = "security group to port"
 type = string
}

variable "protocol" {
 description = "security group protocol"
 type = string
}

variable "sg_ingress_cidr" {
 description = "security group ingress cidr"
 type= string
}

variable "sg_egress_cidr" {
 description = "security group egress cidr"
 type = string
}

variable "main_sg_tag" {
 description = "tag for security group"
 type = string
}
