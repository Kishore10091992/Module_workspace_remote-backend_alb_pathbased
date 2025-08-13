output "vpc_id" {
  description = "vpc id"
  value       = module.vpc.vpc_id
}

output "app-1_sub_id" {
  description = "app 1 subnet id"
  value       = module.vpc.app-1_sub_id
}

output "app-2_sub_id" {
  description = "app 2 subnet id"
  value       = module.vpc.app-2_sub_id
}

output "IGW_id" {
  description = "interet gateway id"
  value       = module.vpc.IGW_id
}

output "rt_id" {
  description = "route table id"
  value       = module.vpc.rt_id
}

output "app-1_eni_id" {
  description = "app 1 network interface id"
  value       = module.vpc.app-1_eni_id
}

output "app-2_eni_id" {
  description = "app 2 network interface id"
  value       = module.vpc.app-1_eni_id
}

output "app-2_pri_ip" {
  description = "app 2 priavte ip"
  value       = module.vpc.app-2_pri_ip
}

output "app-1_pri_ip" {
  description = "app 1 private ip"
  value       = module.vpc.app-1_pri_ip
}

output "app-1_eip_id" {
  description = "app 1 eip id"
  value       = module.vpc.app-1_eip_id
}

output "app-2_eip_id" {
  description = "app 2 eip id"
  value       = module.vpc.app-2_eip_id
}

output "app-1_pub_ip" {
  description = "app 1 public ip"
  value       = module.vpc.app-1_pub_ip
}

output "app-2_pub_ip" {
  description = "app 2 public ip"
  value       = module.vpc.app-2_pub_ip
}

output "sg_id" {
  description = "security groupid"
  value       = module.security_group.main_sg_id
}

output "Ec2_app-1_id" {
  description = "app 1 ec2 id"
  value       = module.ec2_instance.app-1_id
}

output "Ec2_app-2_id" {
  description = "app 2 ec2 id"
  value       = module.ec2_instance.app-2_id
}

output "lb_arn" {
  description = "load balancer arn"
  value       = module.load_balancer.alb_arn
}

output "app-1_tg_arn" {
  description = "app 1 target groupa rn"
  value       = module.load_balancer.app-1_tg_arn
}

output "app-2_tg_arn" {
  description = "app 2 target group arn"
  value       = module.load_balancer.app-2_tg_arn
}

output "lb_listener_arn" {
  description = "load balancer listener arn"
  value       = module.load_balancer.lb_listener_arn
}
