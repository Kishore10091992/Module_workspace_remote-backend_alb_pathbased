variable "ami_id" {
 description = "ec2 ami id"
 type = string
}

variable "instance_type" {
 description = "ec2 instance type"
 type = string
}

variable "keypair" {
 description = "ec2 keypair"
 type = string
}

variable "app-1_eni_id" {
 description = "app 1 network interface id"
 type = string
}

variable "app-1_userdata" {
 description = "app 1 userdata"
 type = string
}

variable "app-1_tag" {
 description = "tag for app 1"
 type = string
}

variable "app-2_eni_id" {
 description = "app 2 network interface id"
 type = string
}

variable "app-2_userdata" {
 description = "app 2 userdata"
 type = string
}

variable "app-2_tag" {
 description = "tag for app 2"
 type = string
}
