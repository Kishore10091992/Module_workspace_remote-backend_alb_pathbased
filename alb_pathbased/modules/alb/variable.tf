variable "internal" {
 description = "load balancer internal required"
 type = string
}

variable "load_balancer_type" {
 description = "loadbalancer type"
 type = string
}

variable "app-1_sub_id" {
 description = "app 1 subnet id"
 type = string
}

variable "app-2_sub_id" {
 description = "app 2 subnet id"
 type = string
}

variable"main_sg_id" {
 description = "security group id"
 type = string
}

variable "lb_tag" {
 description = "load balancer tag"
 type = string
}

variable "vpc_id" {
 description = "vpc id"
 type = string
}

variable "app-1_tg_tag" {
 description = "app 1 target group id"
 type = string
}

variable "app-2_tg_tag" {
 description = "app 2 taeget group id"
 type = string
}

variable "app-1_id" {
 description = "app 1 ec2 id"
 type = string
}

variable "app-2_id" {
 description = "app 2 ec2 id"
 type = string
}
