output "alb_arn" {
 description = "load balancer arn"
 value = aws_lb.main_alb.arn
}

output "app-1_tg_arn" {
 description = "app 1 target group arn"
 value = aws_lb_target_group.app-1_tg.arn
}

output "app-2_tg_arn" {
 description = "app 2 target group arn"
 value = aws_lb_target_group.app-2_tg.arn
}

output "lb_listener_arn" {
 description = "load balancer listener arn"
 value = aws_lb_listener.main_lb_listener.arn
}
